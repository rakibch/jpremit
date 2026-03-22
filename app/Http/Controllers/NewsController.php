<?php

namespace App\Http\Controllers;

use App\Http\Requests\NewsRequest;
use App\Models\News;
use Illuminate\Http\Request;

class NewsController extends Controller
{
    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAllNews(Request $request)
    {
        $lang = $request->get('lang');

        $query = News::query();

        if (!empty($lang)) {
            $query->where('lang', $lang);
        }

        $query->orderBy('date', 'DESC');
        $news = $query->get();

        return response()->json($news);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchSingleNews($id)
    {
        $news = News::findOrFail($id);

        return response()->json($news);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeNews(NewsRequest $request)
    {
        try {
            $filePath = Null;

            if ($request->hasFile('image')) {
                $imageFile = $request->file('image');
                $fileName = time() . '_' . $imageFile->getClientOriginalName();
                $imageFile->move(public_path('uploads'), $fileName);
                $filePath = 'uploads/' . $fileName;
            }

            $news = new News();
            $news->lang = $request->lang;
            $news->date = $request->date;
            $news->category = $request->category;
            $news->title = $request->title;
            $news->description = $request->description;
            $news->image = $filePath;
            $news->save();

            return response()->json([
                'status' => true,
                'message' => 'Record saved successfully.',
            ]);
        } catch (\Exception $exception) {
            return response()->json([
                'status' => false,
                'message' => $exception->getMessage(),
            ]);
        }
    }

    /**
     * @param NewsRequest $request
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateNews(NewsRequest $request, $id)
    {
        try {
            $filePath = Null;

            // Remove old image
            if ($request->hasFile('image') && $request->filled('old_image')) {
                (new News())->removeUploadsFile($request->old_image);
            }

            // Upload new image
            if ($request->hasFile('image')) {
                $imageFile = $request->file('image');
                $fileName = time() . '_' . $imageFile->getClientOriginalName();
                $imageFile->move(public_path('uploads'), $fileName);
                $filePath = 'uploads/' . $fileName;
            } elseif ($request->old_image) {
                $filePath = $request->old_image;
            }

            $news = News::findOrFail($id);
            $news->lang = $request->lang;
            $news->date = $request->date;
            $news->category = $request->category;
            $news->title = $request->title;
            $news->description = $request->description;
            $news->image = $filePath;
            $news->update();

            return response()->json([
                'status' => true,
                'message' => 'Record updated successfully.'
            ]);
        } catch (\Exception $exception) {
            return response()->json([
                'status' => false,
                'message' => $exception->getMessage(),
            ]);
        }
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteNews($id)
    {
        try {
            $news = News::findOrFail($id);
            $news->removeUploadsFile($news->image);
            $news->delete();

            return response()->json([
                'status' => true,
                'message' => 'Record deleted successfully.',
            ]);
        } catch (\Exception $exception) {
            return response()->json([
                'status' => false,
                'message' => $exception->getMessage(),
            ]);
        }
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function removeImage($id)
    {
        try {
            $news = News::findOrFail($id);
            $news->removeUploadsFile($news->image);
            $news->image = NULL;
            $news->update();

            return response()->json([
                'status' => true,
                'message' => 'Record updated successfully.',
            ]);
        } catch (\Exception $exception) {
            return response()->json([
                'status' => false,
                'message' => $exception->getMessage(),
            ]);
        }
    }
}
