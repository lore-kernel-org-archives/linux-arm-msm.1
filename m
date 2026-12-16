Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462925;
	b=xtzq6KQZU+VDioEaMzX+q5UBRz+4GCDUUzS0ac2hv/wsCrHjmK36V3NeNHotadrBOOb9
	 k3Cn0FGqapGG1VtFWuEBdIAHAEydSnUkH9yOVZiwN6XldlL0cnHwiIvG+cn+WnrRjJZWw
	 xRM07OkW/C3rjymTxHiMAdAa5NkvXsVNUIeU934QvdSOS2w8RUM9+fnbQKvFsqBXIIR7Q
	 P5IHC7nZZmEQk9fmUArKCPnJiJ5GfukxnL9KKpgFbMD+6DCK+FV1xdvVPWru7P9LDjSf0
	 /pDwMQWfLI+4qVjEIm+4ZtDzJfn50MsCu3XyRQPShlTPArhEQwO2kD6K9uEcNYHzfkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
	b=HSjotWS6Pmv3pyB9QRHsBzBhlK/CYH+VpC1xiilvBGLAxsIi66Xqnq2EqaUyBBbJpKLU
	 a7ESc6CAz5by2vTjTq0RqVat/ZPlPNE2FoMPNueN6W4hukOPuVo9EZfqCMlGsB1SSOj6h
	 xuibLoTe0ItHWxj34dAFruCE1fqPDVV5NzqN8nepqOVfaiNedQjiuvzJ/GFfBdluNqHiO
	 3DzMVqAPLQqeyiVCi4NJ9p0nZGPvlpK1vMk96OFsKH0TMnifb2hVU6N9is5rLgOayRmp5
	 D0qq1ZBYsT9/LU4wFMzP+tBhgnamISqzgxTDjx4nOQ4U7133jP6al3lTHGcBj7aQkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jw5Z93HL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMeC7MXD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D3CE60A3801
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D3CE60A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jw5Z93HL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMeC7MXD
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK707a2540793
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=; b=Jw5Z93HLdCvafVEz
	LSFABcxwBBvcyBZ5kTs1qKliO+enQKXm3KdPwH83S8cH3JgH9zgGOiKi9rYmx9QN
	vSyesa+LInsQQXk5Op5nrUouDrlYzl/S1WmBVbWnsiW8ZmVr6nq6PZDSy4djbODG
	5rAHpmHOhyU5TxayF1rMT4UxBTNEV6pLjdEfe4V/VdnGFe0rps/zcnkYLJ/lDiaZ
	5o3HoyLf9smrLPo7D2uENfMWWyCyr5NPwIlU2LoAzMBPYyH8i6Ji1zKr9HKzAQAX
	NwrU7g2wSAgrjiXUFVj/FPTqNLZgdDoN1na2mUoGhxE3qVxDTHwDrevwnk/CZXWw
	0C4rkA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h25cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:23 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f6e829e3so701016d6.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462922; x=1798067722; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=KMeC7MXDgcFT/3p2Iif2vupo9yEYckmgSOMGu827aE+sfnQnrh4TqAv6xc832H3DnK
         +iO1miVCy0RsjFJV1cmdcvSEM/RJTyZTwDrLk7T9Py7dgjY0gAyEK/X/0sBE/JkFslIf
         DS2oZiZvZZDwM+96BCL+6OnFwq20p+QiU2/H+3o3zMj3NdsCfH+aBRLYJyX7XQEFHIVJ
         b6Woxls7auIn+2ZfCAOw0b6XN7WR9YcpGPkTGKJbQfyxqT74U5odar9tsAVANKPsV7rs
         XW/pFFe/DEQRsexEjqIzr/OZEZ3iWKMjSSE8FO+B35wcUnkQ8iX4WbaN/Xo3HWlmafZy
         dlVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462922; x=1798067722;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xl/FKw7IPt6KtDwalHmdUmz6DGUxNYgwaU75kqcjJUM=;
        b=vwJEu2yrK1W+sXF47YLJilwM7M9emQ2weffsgaxxep8UjApCD2MhJeHseqmZ6S4hFF
         SYNEdhpNaG7c+lgin0dcDCofUVZuO+NFRHG5Jsn03eWMX0Vy9ZHNFtf+5z0DeIos7NMB
         tVIuL9HpHO436q6xrHy3F4iUiXEK7skmikyXh/v88geqWbVFZ5U0WJtLP3VZ8YA8wBio
         svgi2Tuyatqh3M9/kPVwhp9BMO1aLgHOqg1V2OWNVmjjny2hVmoXKZk1d9BKYGVOFgoG
         ryaWd8QbOFdeRqh1nxTaygI2wErFXAgO6I3iYVYp8DR8G4Y6APOUY5hyyz7SrrPy3gj4
         hb7w==
X-Forwarded-Encrypted: i=1; AL+hErEwBFgWF/ieczfbxluurBWrcJuTg+kL7Gpyd3aPxsinaYMwcQ5QIkQtkS1cn6+arRnBwmOqNiHzIWnsLr/y@vger.kernel.org
X-Gm-Message-State: AB4q+uF37s97GMUi+5oEQkC8PnEu1F/D6Ku2MfRse8dtV9d10A2C+pnK
	bfhro53MPmyUWbt27i1367K8plwgeJr7xE9Hwb1MuHjUuP4Z4ZOZ/TvjYeLCt6ad79ddMw9bsdJ
	Z5eIRBCmO1FQwd9iWAd72/fORrDexr59upa9iR0b6bmUDEFnscXKlKBCmEGT0XODIiQ9V
X-Gm-Gg: AZFdTZcITj2WpVjafpkab0pFvVbNHh7/5IYOZ9VMXdRQJSG32fmovhRifJrkY9fv4Lc
	bS8yMAyYmfI7zO8NNBhqb3r4hoc97a0g/Eu/sKIX6SQ7WqQIGP/utF0HcqcxJfXjL+w+IrFWuLU
	Ibf6wf/zxS5ZbO/ZZ2+3Y0jySqMTyOJ7V4hQqwhT5/RRr+33g+J+ZK1OWCqkqvtuXXND927SdyP
	MSBIM/T6P4L9F2MXCaIPD9Pa4gK3sxO0s0OZHB+GFNXJh6QhVyX/HShZ99P6gLwk54/wVvrGBGJ
	aZZiK2qcirH0wjSxdyEzsVAhjufcDShAAb65kRRvIrwG62Pm7IDfgS+qKz0DX84pNSIjXiq5ICZ
	f+zaGzOCx5kW9nrg4JK/cDDflO9sVZxZfyogzFdOSFCEfG0Q7dxsfw8ZPNzBkgTOkm3gpEqk2W8
	qRmTSPWTuadTMgPuakAubNezfOyjAN6yW1Vqd9EGpaZ6mdPWiLtLNw+9tNM0Yb+G8jWzBIxQbT
X-Received: by 2002:a05:620a:28c7:b0:942:a42a:78a2 with SMTP id af79cd13be357-94edbc9b2eemr73450985a.31.1797462922281;
        Wed, 16 Dec 2026 15:15:22 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:942:a42a:78a2 with SMTP id af79cd13be357-94edbc9b2eemr73445085a.31.1797462921736;
        Wed, 16 Dec 2026 15:15:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:40 +0200
Subject: [PATCH 09/27] media: iris: flush the Gen1 decoder before stopping
 the session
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
Message-Id: <20261217-iris-gen1-fixes-v1-9-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2059;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xjffv805ioF8EA1s2ONFDwuymmBeDM2xux0HkoiWMl8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxtmMi8ucCY3IkjMilyYZRjowmLOnMon2uo3T
 CG5FGSTH+KJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbZgAKCRCLPIo+Aiko
 1ZhYCACcLo1Rnme8ZuNsl29vHqnvmaFcyBrWRRvJWcbLCCu9Vfzhh+gRZkmFyl0Zg7XWtq7ujV7
 ncnPu2kku1bD7FeKv0TjPo4fW6Dl+q2q2qlFU36hpyieu9lEH4cXQj5+P3gyEs0wCNGTzWgs2cv
 Fir8eN0DP+hiiYK5iN1I8ih7uBuZiYlt8JVbDeCvRJVJ/8EnKgaQjQgTm0h3mXxqxqKozyoRtti
 uCq5GOpA7FRDfupyfA4+wDN3nbucC3q9D/Gr7jm94zLHLwHVLwMwD3UbtpumLIWveyeuegTARYH
 rIgdpmLM06HTz5rwDK1oMCo/i1IuZ/mK1038mw+xRoEAr29D
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXx8PoUVYQnihH
 R6xdKSjk33BMDhe2wAMLk9nzgueM6hW+Y475G65tV6w3cSH1iM8UFUfM300LjSuCBObU8P9m24O
 o8OVRveXdIu8wKQJhnajUNBSuMAypSbKoEnUXgN5S3Rs+ATkQR6wIpdYL6i9kBPdfwbKISeBwoR
 jD8FEdBSuxqWZVooGhF9waCm8SRCB9qq93swKYcNzTEG3vXRA4tByTaRyUxSZQPGk5she+t3xH7
 sEmp/9Wg9Bad8mrNtghxqLPv0bRy7xfkbig3Y3GdN1/RqcxuiAgP1fMvl6k2Ceh10kLPpDcfe+c
 pkk7SIYUGE/FQxoQhCHBg71jl2o/qsA8l/9EEN/Gvnt/e8WCbf0BXhefgxbBR6Z5ctRaZgJYi0K
 0EJgM4NTjB93QbQrK2G88V+vqiU5SNHtD9NZgRnkLUVR2EPRLT2oPzw30ZWwzpWIbIMJBfsEsg3
 7Xmjiu4d9wi3/nJ5MCA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX7ATdcg2dJM6r
 /iZR05jXjLAmpp8pBf88VStE0fxPnPglMCa/UZAFqr2AT32zGtyl+0vKXJd0BRzG7V2wOtTRH0g
 loRb34DVHN9Ml+uSvLf5/jvii/sMKn8=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b231b8b cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hoHOKMPHEl4vSkfldKcA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: alzIRq7c_34hwpkXKF9ki1Dnv6sO2EUZ
X-Proofpoint-GUID: alzIRq7c_34hwpkXKF9ki1Dnv6sO2EUZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Decoding vp90-2-05-resize.ivf with FFmpeg on RB3 Gen2 crashes the
firmware (Err_Fatal in video_decoder.c) when the client stops
streaming. FFmpeg stops the capture queue first: the driver flushes the
output buffers and the instance drops out of STREAMING. When the output
queue is stopped next, the driver goes straight to SESSION_STOP and
RELEASE_RESOURCES, while the firmware is still holding input buffers.
It returns them in response to STOP and then dies.

Flush everything before stopping the session, as the venus driver does
whenever the output queue is stopped.

Fixes: 11712ce70f8e ("media: iris: implement vb2 streaming ops")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 20b1497e5bba..3b006c7d51c4 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -211,6 +211,19 @@ static int iris_hfi_gen1_session_stop(struct iris_inst *inst, u32 plane)
 				ret = iris_wait_for_session_response(inst, true);
 			}
 		} else if (inst->sub_state & IRIS_INST_SUB_LOAD_RESOURCES) {
+			reinit_completion(&inst->flush_completion);
+
+			flush_pkt.shdr.hdr.size = sizeof(struct hfi_session_flush_pkt);
+			flush_pkt.shdr.hdr.pkt_type = HFI_CMD_SESSION_FLUSH;
+			flush_pkt.shdr.session_id = inst->session_id;
+			flush_pkt.flush_type = HFI_FLUSH_ALL;
+
+			ret = iris_hfi_queue_cmd_write(inst, &flush_pkt, flush_pkt.shdr.hdr.size);
+			if (!ret) {
+				inst->flush_responses_pending++;
+				iris_wait_for_session_response(inst, true);
+			}
+
 			reinit_completion(&inst->completion);
 			iris_hfi_gen1_packet_session_cmd(inst, &pkt, HFI_CMD_SESSION_STOP);
 			ret = iris_hfi_queue_cmd_write(inst, &pkt, pkt.shdr.hdr.size);

-- 
2.47.3

