Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773937;
	b=lJyXFDDkq/4gr28MxtP4QJnkQ1IMpueAM2GhXT6g16kosDe+AL21b8h49RPtw1izj/Aj
	 ETwkJCohC1XDj83wHVChb1OrkzLeGu/MjjxgjkHFwcWnhPjGofV+Sfmj90MgF+BEOO3n6
	 8ycRvNXZFDnvFlD/8Y4f0clGlrGLSHpNwTiyZH91sjrm3NnrB4ytGWCcfdJ7KSvT2BCB5
	 iMzjOIsLyah4sSccBD2KuItg/FFzBdLKvBYA/vlA7Nhr/kJOSAxdyTR+kGZ3d00tnASIB
	 rNjrybkqhhpI3/d82UvaRZ4Ourz0sYJqCZ8NsVu3pBghhjromZMBeBai70yl+NC6jMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773937;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
	b=CvtCxmWGDuIKqC7SHYkxavFamRBPFV8+T86B2OwxkGfUnp5HnNuCSQ2Bhj4DZ5JJV951
	 7xcHbhga7IPmR4Xi/ZJiMFUMFMCacpKuHWa8rVJRy1f9q/aNtNgDs600bG4NR5X1mlGOQ
	 09pBjNChSUg9qs83SDprUM4wT299MjS+Zyuv6M64/dBPA5is+EXy6uZb/bK1+GxXQjqVA
	 wCjPv3/nGL8eiGHVZC1wUMvDyXmQjL58oncRY+0ChhEE0xKP/kRcw91RXDXlI/eV6J7Gi
	 YRW3kxk9X6k/VDLA0cIC1YpWYHDVYrhxacQ4ASsIsk/MCAVcD5Zt5UxYJEMnrARY98g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDda4F1r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNqc6oVz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9B4606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9B4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDda4F1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VNqc6oVz
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9onBX4140101
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=; b=pDda4F1roXsTol/i
	SagbluHjdjFpcdAIHzXD1hceOM3Wn+fkH6LRq+IrVg7UnOWvgbHNeKJI9ezXYVKS
	QIbscshEHF1MRdhNfOKrvzelIVyCss/eOaC2Ip+uBFAu1TO/6DHJfAvJntADlFTY
	ClDsfjmyXyCP4Fq+Yn+zhNSyEpdlgs/q1y6CBT9Kwsd4jk1JkShqT4c1hjN8QSwR
	6BD3wgITzJhzBMCRDkFTqM8MAzkej1Cqx/MnNJdL4Ftvgqk5KXwurE9SHNG1DQW3
	gnkEls1SYeAoRTM6DX+w96LIto8d6xblIvt8ScBQVdoLcSYmIY4MnpW2+lZ2lkI1
	hAJihQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmeuj9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 13:38:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso2972992a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 05:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773936; x=1798378736; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
        b=VNqc6oVzsT3vyQC0v62azPY3P/fuxiuxe5/Kr6HkPPKeBPnAUVKIrkNpQRd8mXGMqh
         f6FtI+0gbDhjoViUG55DqgH9d3WQYP00U02CVqMNrymPoChQK2zAfnADCUrF2ZEwpNxe
         gnEIP88h1EqW9ZhnzwnLJeSF+8syHBY1K7fdvm5IDYONlJ2LvS1PPXP8ywFuG1IrV6po
         yamWJcVwi4dhP7fl0IBa5DQXL9w467z1CsAMXcS75XI2Ycxh40/O3e46nwhPYSlSh7B9
         dJNeUpRfusqYPEU9V0KnwvcUw277rmywNRwDsFj6ZFcbuLZ0mldhOARzUf3gdW3RcAz4
         33fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773936; x=1798378736;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jelZYLoMcb02sah7E5JLeZfBV1r7CIoQe9Fg0PM66oc=;
        b=fEJg+OvCR2znnEqq7xJh4lDAV2GwdflE9mgFOUr7Lw8hi6vBlFOpK6Ff+yTkxHJK56
         SM1gzsIaC4KTyzNPTPXohT3OY942ihkuv2DNs0FBEcLH8yocBqATpcngSBcB9zsgSHyu
         3enxjed6roH1dlcT35sOklGqAK+2kFkxv6l9yUAONxj2LE6mAeK8YGqpdee0hMZaHJfV
         InpegpDSl0wwymD4WTPmfd1aF/0vHxcddiOsKwVChHlzfG10GB3AWhDkC793IXlaEGgW
         2u7ue4DepTaQNHtBb+hMAPfEaXccKYdXiEJCVS2K0yMmBX97WR1uS6KO2QDD/VDymDc7
         Vp7w==
X-Forwarded-Encrypted: i=1; AL+hErEozJz+xrmSfUNRFXicY880xPxhqrXIJWMf1Y1j2pYaJKTE6NwPSzj8eiwNE/t2qVd0QKnkwqaIiLxmQ1uv@vger.kernel.org
X-Gm-Message-State: AB4q+uH5PGkQxeKGheaOMZzVoj+801cEECQmTLDz3oPqMpFQ5D/TGsvQ
	D6Nh/Xa/itDLQnzP3dRpqungO4Tov1yQ1ZDED74ij/QiE3Xq9hye7oMnFDIDSpoPtP0hm0I1YZl
	Wj9zfHJFHez+w86SSQZbYv2XjV0SvSMqAWhS7njhm5S+TX83RPcAYA257RCk7Ul8Shget
X-Gm-Gg: AZFdTZd7K1MtBJo4R83BdQogOM7hR11UpY18usMqSda14ofMb3ulH7xxkXXTIV8CVPJ
	MpPXDtqtTp851wsJMXzw6mYOFiip5Y8RMt9fbA7yP1KGEE5ph7Vym1ulUZ3Afnq1FRGWbbw33lE
	vvBRiX9y9xkob6vNtNfSkCBTsaOH4OVY+GjNctEKPms0UNXWOLQyMGcxKEMrctVBdRZGgu8C+yt
	5fHQzq84Ny+/E94NebWFk2rwkmGYEFW3fOb83oDn2ef5fJ8wx5kNm/Q2BBwv7cdedZqq1FWeHwC
	Ua+eYOUSNV4SqvEG3QYfSglABl+oxGBvQJJ2YZyHU2lgonpf5Px+iHg9eUHNbRUgHEUEwrZMHS9
	q9RJkJE0wNSnOwSgEHCoC3S/pfHBO+NjUJFWecjq+7Og/VE45CmLOyiM6a9LZaUKm6SpA57jXSB
	eaQkvBV4q7dJpah26xidMd
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c51c:6c76 with SMTP id 98e67ed59e1d1-3b9c51c6e8amr2460077a91.40.1797773935702;
        Sun, 20 Dec 2026 05:38:55 -0800 (PST)
X-Received: by 2002:a17:90a:dfc8:b0:3b9:c51c:6c76 with SMTP id 98e67ed59e1d1-3b9c51c6e8amr2460062a91.40.1797773935223;
        Sun, 20 Dec 2026 05:38:55 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:54 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:17 +0530
Subject: [PATCH v2 06/15] drm/msm/dp: use DSC transport bytes in the TU
 calculation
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-6-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2746;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=pkhHVgk8WGWJs+lpPP1VS/NbaAllfFL7pMklT+acBsE=;
 b=6EkAVNSYSpsVN+VxVoi7k6mxK5RfIAa3jQuTiumJQXM05OQRTk5w3SJSv6EQMn3qp909yTW0N
 1mFkrFF6E3SDwS6/5FrCgbAYBTFa2IEi9XizHq4tk3HQUPt8gYSTEwp
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: 2qgETJH5T6ERaEp7uZwQXZUtgK9lwOzg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX3G4flO3VEvdM
 LLIL1XTI/sAFy+RYC5B3qJAC37po5PSboxzbSh9Pg7Oc/hX/nDYWkXGI6p2Hq5F8CKPNfGZORSK
 d1eNYO4kty6niinbxokw7dlp73WRY9SOQg2C7rublntaC7hy3JcLvltWXzMF0fTYj6npMzqm9nE
 ghYwnlhu2jaxz6fNWAUuyeeEQI71GsTOQUT5Y3Vm4SujMs0EvrcBIOs3PDnvH0buXStgK+qILBc
 GTpXF5+Ryj84GwguseJaz/F942BdyxplId2kHNnyO4ZjIe40n+fsXs2kdHglgbN4oxrgmfbv4ur
 NWe02J3f1ULwFMoCfdDXaZNKM8OKYDcRjvIt7YMcpykwE2sAMgP0i62juBmqY83G5BSPtfKVhSD
 v/w/RaxqIUeeHdTey5oSaIjDNqf2VN54SZUIpZ1tUTBO15tk+nxNyMvpd9gX9fHYTOQL3BDygig
 R2ilUB2xXtoOeRXWFRg==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b27da70 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=oMKn0NEuG-ROcJ3CQuAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 2qgETJH5T6ERaEp7uZwQXZUtgK9lwOzg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXyNfJllbhSU2l
 29FU3I2l/GWmwPZ+BXXOleyIDzJo70ya+NOsaldb2QSaA8SxaoypNEO+POCErdlUFq7N6k2ucR6
 6LROQUt7rnxa7yghCRn0PuPm5312iAY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

The TU calculation has to account for the actual compressed bytes sent on
the DP link when DSC is enabled. The transport length includes the slice
payload, end-of-chunk symbols and lane padding.

Feed the byte-accurate DSC transport length from the checked mode into
the existing TU algorithm. Represent every three compressed transport
bytes as one synthetic RGB888 unit, preserving the exact byte demand
while reusing the established fixed-point calculations. The uncompressed
TU path is unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 8a6c600b1242..de0aabdda68b 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -23,6 +23,7 @@
 
 #include "dp_reg.h"
 #include "dp_ctrl.h"
+#include "dp_dsc.h"
 #include "dp_link.h"
 
 #define POLLING_SLEEP_US			1000
@@ -103,6 +104,7 @@ struct msm_dp_tu_calc_input {
 	int fec_en;     /* fec */
 	int compress_ratio; /* 2:1 = 200, 3:1 = 300, 3.75:1 = 375 */
 	int num_of_dsc_slices; /* number of slices per line */
+	u32 dsc_transport_bytes; /* Per line, including EOC and lane padding. */
 };
 
 struct msm_dp_vc_tu_mapping_table {
@@ -900,6 +902,17 @@ static void msm_dp_panel_update_tu_timings(struct msm_dp_tu_calc_input *in,
 	if (!in->dsc_en)
 		goto fec_check;
 
+	if (in->dsc_transport_bytes) {
+		/*
+		 * Treat every three compressed transport bytes as one synthetic
+		 * RGB888 pixel while reusing the established TU calculation.
+		 */
+		tu->bpp = 24;
+		tu->bpc = 8;
+		dwidth_dsc_fp = drm_fixp_from_fraction(in->dsc_transport_bytes, 3);
+		goto dsc_timing;
+	}
+
 	temp1_fp = drm_fixp_from_fraction(in->compress_ratio, 100);
 	temp2_fp = drm_fixp_from_fraction(in->bpp, 1);
 	temp3_fp = drm_fixp_div(temp2_fp, temp1_fp);
@@ -925,6 +938,7 @@ static void msm_dp_panel_update_tu_timings(struct msm_dp_tu_calc_input *in,
 
 	dwidth_dsc_fp = drm_fixp_from_fraction(dwidth_dsc_bytes, 3);
 
+dsc_timing:
 	temp2_fp = drm_fixp_mul(tu->pclk_fp, dwidth_dsc_fp);
 	temp1_fp = drm_fixp_div(temp2_fp, tu->lwidth_fp);
 	pclk_dsc_fp = temp1_fp;
@@ -1506,6 +1520,13 @@ static void msm_dp_ctrl_calc_tu_parameters(struct msm_dp_ctrl_private *ctrl,
 	in.fec_en = 0;
 	in.num_of_dsc_slices = 0;
 	in.compress_ratio = 100;
+	in.dsc_transport_bytes = 0;
+	if (panel->msm_dp_mode.dsc_enabled) {
+		in.dsc_en = 1;
+		in.fec_en = 1;
+		in.dsc_transport_bytes =
+			msm_dp_dsc_line_bytes(&panel->msm_dp_mode.dsc, in.nlanes);
+	}
 
 	_dp_ctrl_calc_tu(ctrl, &in, tu_table);
 }

-- 
2.34.1

