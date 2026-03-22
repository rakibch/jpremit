<?php

namespace App\Http\Controllers;

use App\Http\Requests\AgentAddressRequest;
use App\Models\AgentAddress;
use Illuminate\Http\Request;

class AgentAddressController extends Controller
{
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAgentAddresses()
    {
        $addresses = AgentAddress::orderBy('prefecture')->get();

        return response()->json($addresses);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAgentAddressesByPrefectureGroup(Request $request)
    {
        $lang = $request->get('lang');

        $query = AgentAddress::query();
        (!empty($lang)) ? $query->where('lang', $lang) : NULL;
        $addresses = $query->get();


        $addresses = $addresses->groupBy('prefecture');

        return response()->json($addresses);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchSingleAgentAddress($id)
    {
        $address = AgentAddress::findOrFail($id);

        return response()->json($address);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchAllPrefectureList()
    {
        $prefectureList = AgentAddress::select('prefecture')
            ->distinct('prefecture')
            ->get()
            ->pluck('prefecture');

        return response()->json($prefectureList);
    }

    /**
     * @param AgentAddressRequest $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeAgentAddress(AgentAddressRequest $request)
    {
        try {
            $news = new AgentAddress();
            $news->lang = $request->lang;
            $news->prefecture = $request->prefecture;
            $news->name = $request->name;
            $news->address = $request->address;
            $news->map_url = $request->map_url;
            $news->phone = $request->phone;
            $news->created_at = now();
            $news->updated_at = now();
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
     * @param AgentAddress $request
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function updateAgentAddress(AgentAddressRequest $request, $id)
    {
        try {
            $address = AgentAddress::findOrFail($id);
            $address->lang = $request->lang;
            $address->prefecture = $request->prefecture;
            $address->name = $request->name;
            $address->address = $request->address;
            $address->map_url = $request->map_url;
            $address->phone = $request->phone;
            $address->updated_at = now();
            $address->update();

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
    public function deleteAgentAddress($id)
    {
        try {
            $news = AgentAddress::findOrFail($id);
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
}
