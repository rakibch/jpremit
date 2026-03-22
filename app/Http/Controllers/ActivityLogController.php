<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use Illuminate\Http\Request;

class ActivityLogController extends Controller
{
    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function index(Request $request)
    {
        $query = ActivityLog::query();
        $query->when($request->keyword, function ($query, $keyword) {
            $query->where('id', $keyword);
            $query->orWhere('log_name', 'LIKE', "%{$keyword}%");
            $query->orWhere('description', 'LIKE', "%{$keyword}%");
            $query->orWhere('subject_type', 'LIKE', "%{$keyword}%");
            $query->orWhere('subject_id', $keyword);
            $query->orWhere('created_at', 'LIKE', "%{$keyword}%");
        });

        $activityLogs = $query->latest()->paginate();

        return response()->json($activityLogs);
    }
}
