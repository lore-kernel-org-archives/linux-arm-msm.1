Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451974;
	b=acbfaBjLnyrIlQY0GX+lbQRVvPGB+GZd4Ky8jIvpTOTwH6SkcYdJmy3UEWZV7QqYEPrA
	 /U7m++QlRx+4SRYQpS829VVd6JlsFRySNDadEyg0duHAg1AJ7zHxbBcsOJB2s+JVPUXQR
	 Y0dveB+88MCukKYvTh9ackg14phpRwLEoJFiI5HbibqBjbVVWzGnFx/m+5JJJZFNyCctF
	 BnchqyoSmrgEbFtax7pFs2H6GOoZkpB3cObASSB38HrozqhoZBwXgHBdGQlq0lCXFOYW5
	 BA3y6FDhPbLAOB4dMSnrZ11Yy0QZIV4sgz4wLguY5Z+zPxTp2EVcp7DkjJ+7fkXwXcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451974;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
	b=XTgQN92E82uTAKBM+CGagXbmS7oAIfklTol5mfRbDZfWNMbxqCqgMIVquNA8O5+qJD5i
	 7Vx/8kRdN/hkHoqoU/+wGhayp0vnSbpnSV2to0wBdU3O7FfWy9QGlwScyjbdVZbrdHweT
	 Aw4lqlfG5AsCiIqBTrWVe/ihDbS4AUD5sennLklrsQY4dr87CoRTqnxmrhP6oon2Zx1D/
	 ykRN6WOPV0lk2lPHRhFmWTXesLP6jdt6SRWBeF7zsi+VRcAddg/ethVJNRPVfpY4S/p1v
	 xAYiZTrYCzCg4lm3+9yMtpfxCazR87E/5JL+5KPVHMtGXxmAGCICFqtLcrFppW718Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG6cNhOv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmK38gtU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB47C606A689
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB47C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aG6cNhOv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmK38gtU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS8BJab197133
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:59:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=; b=aG6cNhOvvP20dfH8
	ibjCOzKg3flElpwO6Vq8H/qrP/kF3dft/JXKFEJ16h2wFnP4LHdWFI1AHVMmzGL6
	H0fUUgGwGLFwM1/t7X4MAN4NjxrhnQo6IyWIhgEYkBtzbNlABUpmWGSFDRuf9sif
	HHOWgyKwogxv5P50EEDPK5tLxkJpkAb+kRRifZ/hjwb+Wr0hH15n+3na6/cZ6B4m
	VezG/fHh4QftYRf6YRwMm0yC8iu8BpsyPPz3VOBEzJv1ATUWeAhrWAwI5YijxXY9
	068Z5XrzzHGRB3mJAnVwFwxsXqifcso3uza5EqTBRcV96+1WYuZWhPKOsr+ybPJk
	co0eig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rra6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:59:32 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc4d101c94so1373453a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451971; x=1799056771; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
        b=fmK38gtU/9f8NXfQsj5lLQbbe7v2D+Ieyr0+XDEJgzKEqt+bSTZ+silq8Mp3rqI4Eg
         5Ik+KORV0GAZKVZKB3faMfRCvQ/dGyD8Tv5zDpaMEDH2uwaHgmAOQt1Q1Dcg9mKBt5VY
         zVlXOmywyH7Nc5IRNv7fT+nNpbq/JQ53zK6x382BKQH47RngxLSRnfTJZTIDoExDESi/
         1Fc5ePSkIZ1ehRa75CAHRL0L29jCeGqr94Dzld4V59xT01XB9TU+KQekw2Jp7iJRCE2g
         aIt5MCh5e2UYzzHReZi3NoodKLZZUDaC/44C+VfKAhiNU+F4JNKy70sA2Jbtq23O/m6g
         jMfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451971; x=1799056771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQnenw9Pdx1/N/+UeyEF9cqy/48I9/BRELWp2pZIgWo=;
        b=Ru9e0HQh9vcSz8qz50dLAzs2XA3Euc/fqVVG1RxCM06WBQHSEqaUNA6lztJiKalpYx
         KomXUzoJ9jRcoCU4gaNUzzRW5LBBigY0CE8SwUSHBAgrd6X3ZhHVHxwMlP6Dghf9jdwd
         SKCYhvUVLWHfkExpM0f0Rab46Jazf5zn20En4JDGyH0bWXICk5JMuMUIyUGwpT8yd6Cg
         UbcyCaAmfMa9ILQW01RBfI6wlOLNRX41jVg5JWli/QA/e1qdM0Q75HJewr3bKDERcfix
         jBOrlESHxRkKRsariW0XjXlkZOJaOJQD2kBK8FxklfyPmOUHfoFWPy3N7yJ4DtirdHAd
         Lpiw==
X-Gm-Message-State: AB4q+uFo86rcafRdGOD7wI1mzIMaPSoCJzYDZE1cetQfsb6UYTsYkeT5
	PhIfD6GCtr/yubbfilGJTRdrclHWmReVWdIxnG8Sfq0QPco5GzsJck3ljGapX+lKamn/yfi83uG
	7ha6FrNRq8Vkm26cjpLONnygBEBh3H7Y4Raubzw81JZ0Wr78ceD9Vj2mExyi1mnJAiKo=
X-Gm-Gg: AZFdTZejX1ekJZDo5W/6w2oMdyik3uqjooOFSm9VhbnzuNDDVleUePhXZu4mYWh9wgk
	Wrvgp6J+6jPsi5EYAd3IVPEGnND6v5HWkPXJYWjgPUNXqw3myexml1Hkw8mxCa9SgVIZ4qJ2V3V
	tA6gKAx1q3HMjQ4e3yIBRxw2T6fBsy9C4nza60y0TLas5Tb8CKnk9MDT1Ikz3Rs2MxYlrSSUFJ5
	qefCVv8skOY8zw8/6cHKdTSSzDTV1fR8wSEmxXsD3NtW/4lxSP3XyrIyDP5rUtPbk2xOEcwIDVC
	7VLq5PH2xrO5MGH2g3WN+fxliKMBrkU9VhZbXQ+RGOcs8qyg/kzrxafFPi7ySW3AEUYGldiraq0
	g0OD8DGLSCT++qbd5EWh/3zpB/zWlP0YVlb6oQVATUYpGyyAuzp9qF5iweeppi8BucriXatnfb7
	hSbui04Yaqlwhj+g==
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr15067571a91.13.1798451971181;
        Mon, 28 Dec 2026 01:59:31 -0800 (PST)
X-Received: by 2002:a17:90b:264d:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3bbbb4a1550mr15067556a91.13.1798451970674;
        Mon, 28 Dec 2026 01:59:30 -0800 (PST)
Received: from hu-kotarake-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23002004a91.4.2026.12.28.01.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:30 -0800 (PST)
From: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:29:03 +0530
Subject: [PATCH 3/3] arm64: dts: qcom: shikra: mark Type-C port as wakeup
 source
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-add_wakeup_support_pmic_typec-v1-3-620b971aa401@oss.qualcomm.com>
References: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
In-Reply-To: <20261228-add_wakeup_support_pmic_typec-v1-0-620b971aa401@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451951; l=1228;
 i=rakesh.kota@oss.qualcomm.com; s=20250919; h=from:subject:message-id;
 bh=glPyyVttRJf5JS8yMMtw67ikjXpmBJE8ADx2YP0TUlI=;
 b=1Jo/WqMYBnOSAuKFUXEGUlG/VQv0RjnTk9HTeSGmP+rHdtYk1le5kYnECjs+G8f9NR4fy91rb
 4hfLhjaqy0AA+8dsCGlN4/ko4UWw08IpCv8KBORc4mTHoEdlszqZZ7G
X-Developer-Key: i=rakesh.kota@oss.qualcomm.com; a=ed25519;
 pk=dFhv9yPC8egZglsSLDMls08cOvZKZkG6QQn1a/ofwNU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfXw2ywJrBrhKUb
 GUYiXX2guahW2KQ5SBYmQtvMxflmx9fdkNVa5mPXqDK6NisX3I5ggV5N68Jx3ckv6uVlDvK9BqN
 +6P8VCyJmn4HS1lg+moY++SRSg67kw6dG8DDfj045WvWMv01YRJ6Y/olUU6HC6qhDvE5C9E4FY4
 7kSCpSyP63VE8nelWrG2RJJ6bzEPsr8tltZGyoY/lDJev8Bhm+/4BdPIhhZXVP0rdaGCfleIcfc
 DPYCSCzSH6OxSTjBPgppxAyfEgMVZan6Y2unN5v/QBLt2df03+8tAL2HwRBbFGaoxGnDmQ1ZsJU
 q36jM40khqeHSKmga87atJUf5uxyyGHW0l2201GVI3ZULFsUoyU9JvWmP0QYTm443ujb0BJ11OT
 6TonppfN2dFYAjOrl3UxM+ctXlmnU46HS7DFhrhcEokO77YL1Pal4gDhPyinq5D+QrBXeXX9KHR
 hFzDDpq75CZUK0ZUf8w==
X-Proofpoint-ORIG-GUID: fJFLa7xjZu2mXljvDn1RWOaQKzFem8fx
X-Proofpoint-GUID: fJFLa7xjZu2mXljvDn1RWOaQKzFem8fx
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b323304 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=q1YP9pBv3rlzRUsfnmUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX24iqDweE4M5G
 Ry6C4D955Xcyu6KmOQIiI56KTRIgOIQnSBJ5mvYJ27iKhzxk/YXyzF1yhTFh7H9ZYIRTqH88bR8
 aTTXvTBVbiq59iVhoRFRdRc1aUz319o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280038

Allow VBUS and cable attach/detach events on the Type-C port to wake
the system from suspend, on Shikra CQM and CQS EVK boards.

Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts | 4 ++++
 arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
index bde3b7d81ace..600df7014a74 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqm-evk.dts
@@ -56,6 +56,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&pm4125_typec {
+	wakeup-source;
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;
diff --git a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
index 2ded25c4304e..1d6510dae499 100644
--- a/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
+++ b/arch/arm64/boot/dts/qcom/shikra-cqs-evk.dts
@@ -52,6 +52,10 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&pm4125_typec {
+	wakeup-source;
+};
+
 &sdhc_1 {
 	vmmc-supply = <&pm4125_l20>;
 	vqmmc-supply = <&pm4125_l14>;

-- 
2.34.1

