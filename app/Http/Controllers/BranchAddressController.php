<?php

namespace App\Http\Controllers;

use App\Models\BranchAddress;
use App\Models\Country;
use App\Models\OfficeAddress;
use App\Models\GlobalOffices;
use Illuminate\Http\Request;

class BranchAddressController extends Controller
{
    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchBranchesByCountry(Request $request)
    {
        $countryBranches = BranchAddress::where('country_id', $request->c_id)->first();

        $countrySocial = Country::where('id', $request->c_id)
            ->select('fb_url', 'tt_url', 'tw_url', 'insta_url', 'yt_url')
            ->first();

        $branchWithSocial['countryBranches'] = $countryBranches;
        $branchWithSocial['countrySocial'] = $countrySocial;

        return response()->json($branchWithSocial);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeOfficeAddress(Request $request)
    {
        $address = OfficeAddress::where('office_name', $request->officeName)->first();

        if (!empty($address)) {
            OfficeAddress::where('id', $address->id)
                ->update([
                    'address' => $request->officeAddress,
                    'phone_mobile' => $request->officePhone,
                    'email' => $request->officeEmail,
                    'fax' => $request->officeFax,
                    'coordination' => $request->officeMapCor
                ]);

            return response()->json([
                'status' => true,
                'message' => 'Record updated successfully.',
            ]);
        } else {
            $officeSave = new OfficeAddress();
            $officeSave->office_name = $request->officeName;
            $officeSave->address = $request->officeAddress;
            $officeSave->phone_mobile = $request->officePhone;
            $officeSave->email = $request->officeEmail;
            $officeSave->fax = $request->officeFax;
            $officeSave->coordination = $request->officeMapCor;
            $officeSave->save();

            return response()->json([
                'status' => true,
                'message' => 'Record saved successfully.',
            ]);
        }
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchOfficeNames()
    {
        $address = OfficeAddress::select('office_name')->orderBy('office_name')->get();
        return response()->json($address);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchOfficeAddress(Request $request)
    {
        $address = OfficeAddress::where('office_name', $request->office_name)->first();
        return response()->json($address);
    }

    /**
     * @param Request $request
     * @return \Illuminate\Http\JsonResponse
     */
    public function storeBranchAddress(Request $request)
    {
        $address = BranchAddress::where('country_id', $request->bCountry)->first();

        if (!empty($address)) {
            BranchAddress::where('id', $address->id)
                ->update([
                    'phone_mobile' => $request->bPhone,
                    'email' => $request->bEmail,
                    'fb_mlink' => $request->bMessenger,
                    'fax' => $request->bFax,
                    'line_zalo' => $request->bLineZalo
                ]);

            return response()->json([
                'status' => true,
                'message' => 'Record updated successfully.',
            ]);
        } else {
            $officeSave = new BranchAddress();
            $officeSave->country_id = $request->bCountry;
            $officeSave->phone_mobile = $request->bPhone;
            $officeSave->email = $request->bEmail;
            $officeSave->fb_mlink = $request->bMessenger;
            $officeSave->fax = $request->bFax;
            $officeSave->line_zalo = $request->bLineZalo;
            $officeSave->save();

            return response()->json([
                'status' => true,
                'message' => 'Record saved successfully.',
            ]);
        }
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchOfficeAddresses()
    {
        $addresses = OfficeAddress::all();
        return response()->json($addresses);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteOfficeAddress($id)
    {
        OfficeAddress::destroy($id);

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }

    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchBranchAddresses()
    {
        $addresses = BranchAddress::with('country')->get();
        return response()->json($addresses);
    }

    /**
     * @param $id
     * @return \Illuminate\Http\JsonResponse
     */
    public function deleteBranchAddress($id)
    {
        BranchAddress::destroy($id);

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchGlobalOfficeNames()
    {
        $address = GlobalOffices::select('office_name')->orderBy('office_name')->get();
        return response()->json($address);
    }
    /**
     * @return \Illuminate\Http\JsonResponse
     */
    public function fetchGlobalOfficeAddress(Request $request)
    {
        $address = GlobalOffices::where('office_name', $request->office_name)->first();
        return response()->json($address);
    }

    public function fetchGlobalOfficeAddresses()
    {
        $addresses = GlobalOffices::all();
        return response()->json($addresses);
    }

    public function storeGlobalOfficeAddress(Request $request)
    {
        $address = GlobalOffices::where('office_name', $request->officeName)->first();

        if (!empty($address)) {
            GlobalOffices::where('id', $address->id)
                ->update([
                    'address' => $request->officeAddress,
                    'phone_mobile' => $request->officePhone,
                    'email' => $request->officeEmail,
                    'fax' => $request->officeFax,
                    'coordination' => $request->officeMapCor
                ]);

            return response()->json([
                'status' => true,
                'message' => 'Record updated successfully.',
            ]);
        } else {
            $officeSave = new GlobalOffices();
            $officeSave->office_name = $request->officeName;
            $officeSave->address = $request->officeAddress;
            $officeSave->phone_mobile = $request->officePhone;
            $officeSave->email = $request->officeEmail;
            $officeSave->fax = $request->officeFax;
            $officeSave->coordination = $request->officeMapCor;
            $officeSave->save();

            return response()->json([
                'status' => true,
                'message' => 'Record saved successfully.',
            ]);
        }
    }

    public function deleteGlobalOfficeAddress($id)
    {
        GlobalOffices::destroy($id);

        return response()->json([
            'status' => true,
            'message' => 'Record deleted successfully.',
        ]);
    }
}
