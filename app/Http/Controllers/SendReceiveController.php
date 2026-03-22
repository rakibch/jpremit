<?php

namespace App\Http\Controllers;

use App\Models\HowToSendRegister;
use App\Models\QuestionAnswer;
use Illuminate\Http\Request;

class SendReceiveController extends Controller
{
    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeQuestionAnswer(Request $request)
    {
        $qa = new QuestionAnswer();

        $qa->category = $request->cat;
        $qa->question = $request->ques;
        $qa->answer = $request->ans;
        $qa->lang = $request->lang;

        $qa->save();

        return response()->json([
            'status' => true,
            'message' => 'Record saved successfully.',
        ]);
    }

    /**
     * @param Request $request
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateQuestionAnswer(Request $request, $id)
    {
        $inputs = [
            'category' => $request['category'],
            'question' => $request['question'],
            'answer' => $request['answer'],
            'updated_at' => now(),
        ];

        try {
            $query = QuestionAnswer::query();
            $query->where('id', $id);
            $query->update($inputs);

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

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteQuestionAnswer($id)
    {
        try {
            QuestionAnswer::destroy($id);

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
     * @param $lang
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchCategoryWiseQuestion($lang)
    {
        $categoryQues['register'] = QuestionAnswer::where('lang', $lang)->where('category', 'register')->get();

        $categoryQues['send'] = QuestionAnswer::where('lang', $lang)->where('category', 'send')->get();

        $categoryQues['receive'] = QuestionAnswer::where('lang', $lang)->where('category', 'receive')->get();

        $categoryQues['jrf-wallet-app'] = QuestionAnswer::where('lang', $lang)->where('category', 'jrf-wallet-app')->get();

        $categoryQues['jrf-card'] = QuestionAnswer::where('lang', $lang)->where('category', 'jrf-card')->get();

        $categoryQues['other'] = QuestionAnswer::where('lang', $lang)->where('category', 'other')->get();

        return response()->json($categoryQues);
    }

    /**
     * @param Request $request
     * @param $lang
     * @return \Illuminate\Http\JsonResponse
     */
    public function searchCategoryWiseQuestion(Request $request, $lang)
    {
        $keyword = $request->keyword;
        if (empty($keyword)) {
            return response()->json([]);
        }

        $query = QuestionAnswer::query();
        $query->where('lang', $lang);
        $query->where('question', 'LIKE', "%" . $keyword . "%");
        $query->orWhere('answer', 'LIKE', "%" . $keyword . "%");

        $result = $query->get();

        return response()->json($result);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAllQuestionAnswer()
    {
        $categoryQues = QuestionAnswer::get();

        return response()->json($categoryQues);
    }

    /**
     * @param $category
     * @param $subcategory
     * @param null $lang
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchHowTo($category, $subcategory, $lang = null)
    {
        $query = HowToSendRegister::query();
        $query->where('category', $category);
        $query->where('subcategory', $subcategory);

        if (!empty($lang)) {
            $query->where('lang', $lang);
        }

        $query->orderBy('lang');
        $query->orderBy('section');
        $data = $query->get();

        return response()->json($data);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeHowTo(Request $request)
    {
        try {
            $collection = collect($request->formData);

            $collection->map(function ($item) {
                HowToSendRegister::updateOrCreate(
                    [
                        'lang' => $item['lang'],
                        'category' => $item['category'],
                        'subcategory' => $item['subcategory'],
                        'section' => $item['section'],
                    ],
                    [
                        'content' => $item['content'],
                        'updated_at' => now()
                    ]
                );
            });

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
     * @param Request $request
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateHowTo(Request $request, $id)
    {
        try {
            $inputs = [
                'content' => $request['content'],
                'updated_at' => now(),
            ];

            $query = HowToSendRegister::query();
            $query->where('id', $id);
            $query->update($inputs);

            return response()->json([
                'status' => true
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
    public function deleteHowTo($id)
    {
        HowToSendRegister::destroy($id);

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }
}
