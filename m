Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343294;
	b=k/rQVuyeLM5bUt93VrQjwD8J5kw13bRO/WNH0N72j8wKnAmidnTv+WLO0CrLjhzC+sqI
	 I4ZooYbIzBKWRLum5MioKfBrG0GK63YIJWNh9zvcb6k4t2ppas/wYpY7ZEGyOW5nFsXmE
	 HZl3dTGccChKptAZIXpNvSzwP1RCNo8bVBPCQfxGkktag5NVNCj3ICOcC2CldYu9AsQ3t
	 dtxntESwWX++qQ+yQd8sHTRSdhVkrjiWFBPDegP7V/+gdqzw3bN7neNfuw2ZGuXprm2uD
	 kKYGevEVasNBKIDUN2VbGGj4OnDxb8Q08JoaaPiuuMzrTG7iSQ4iDr1fwxNMreJcPrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=;
	b=sk56314lMzP/7utj+pOWRFS+nRdk7huWsdkVPVOeYT9ys0Dy6IFVyPezVbxcqniWVTIi
	 r4oX/d+vJd6xpUSdux4XeH3jcYLvF+xMu6U3Ezp1tGpef79cnuIhR3ZLh/zBKCoPcOJ8n
	 j1f3pDqfRoTZzMTKlycgLsyIjXiC4kuGnt0UFz5tfzeTZlEsjocS0BbZ+DFi2V6yc/xlP
	 0YuXW8R3bf113k6kiowoor6cEwdDf+D8J9pXy/tnLW7fNqlHXppgsEfunvCZtyAU4AXqx
	 FejU+eivF5ejiD1WyTE/5RMV0gk14zYmqBPGZyR3Ed6bpWC7Q67KD04yr0qwVXIzT2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3fr08pv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LKEbXbc/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EA8606A687
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EA8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F3fr08pv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LKEbXbc/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bWD4090808
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=; b=F3fr08pvBD9sESg9
	JoxD8LyecTExsSPDNK+EXzICR71C0x1OzutgjtDa3N2LNvZMkGlAi9V7yIxST6Bm
	y/KhcSntUzvAv3H1WVhLxLqhP0xL/cisrQ+cJZDaSfbHF0yueeXd+WPlGInb8mRy
	8SkxsWH9BnuFCBC/bdJKon9doPRveclbQafgD79TQz0TiXhKAbt2uK1PMxAY0zEC
	In0vV7mU9okr0+EQiljUMdMM6+4dFzqnszbvNBF9kslEF/EAMgnVAw7aA2JKinP5
	t9tAes8tgXKw2bCsQHs2OLAVe8c75B4GOESFgoiUx8AhizuYAgw5WgNLZNxGAOM6
	xiu47Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbpse-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:32 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1729dd122so54745241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343292; x=1797948092; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=;
        b=LKEbXbc/ulI/czfdNDryImc5H9EauKsBJvHfR75RW7Kr77Mvn3OkAS/CuytebGTHmA
         /ITMUkN5uTMHu3I9VckUG8q3juVrP2+KElc7dZER7sxCkqezp3IgpFppV8KqcyykAtrC
         E1gE2cW/FF44zFC5R3+u4wMM53eXjz8LHvNUL492iEMnnVue9MEn3N7K4ct37k5w2n+C
         lSgD7Kr1T9N6Gm3xyKFfr7cFg24jlLCbkn8wXm3nu9gFHj5yIQyksuHpUf1KOnHLdoBV
         RKahED/PqWB0wGNRncECQ3ORKJdofHZoZlNegEJ4m2AnHNKzzQsGzLbVVfO0s9jYR3Cr
         Q/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343292; x=1797948092;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSC52z5qBZ4wdAmywYBYgLHxREtHlIc8Qy8ABFtf038=;
        b=RU+PKp54X4+wEv9s/2bRWK5pXBEbKyV+suumDnZYM9cRXvkWNQEINyiMOM+ddpttbI
         ziBADtQUInafTdKCwhF+FC8DWQmjFjpHcOacD75U+4f+Hi3pQy6IsnU2jx6d/yg2ZlVB
         zFoAn/atrTd/8Ppq2XOxRGHHUGazs6qr/b7bBtZz1BPmh5jjnoK1qllqd6X7cBpxTvI+
         dzwbV8CqGKDo088U3pOc7vyIA2n++XZpenAZd7IRIeLhlq/ridzIjbZcUvizC5AzOGF9
         k8KiZHIoDNjJcHViYq5vzdY3Q1lJ+fmE2OTkrraK7YibkvGtlhx5J9s4PcwdLrw/SuOe
         vXtw==
X-Forwarded-Encrypted: i=1; AL+hErFcK59rlJ8Gr8DQSuMoYFlWqDnZ1C23WlQdnzsa/4nw0SKEnSWbj3i3851PXihO37WKGKKD3ya4R0jX+UFz@vger.kernel.org
X-Gm-Message-State: AB4q+uFu56PkWktrnRSAN8iYsN8oWORnaUYLJc7CahMf4LlJxk4UXmZB
	EDXjhf/YkqfA0Vn5tEmA/0NxKHauDE9kyT4lO/YEJ+ANEVKXrtEXsYMhhzPGq+PNuZyIehKRl1H
	/5J+QMX99Wz/awwpIjcxKDYsoob+/AIoXz9BqbfaJB2rw7PGPGPzX4dWR9vXZ1xjARNTy
X-Gm-Gg: AZFdTZfcAuifVBEepobzC+fzTq4MIX48Z9P8akUZ/gN113zDaqri3X11IN+mZbHrfsH
	V8LVN70Z36tIXk9g0TB/mErASAvBXt8AfaCMZwkWz6vebYj+iDmnwI2AOv9lQwqNL7b90O6petm
	8A4pX5hjZYqt6Z5iAozL+dlqp5rizMqaMpJnXjlEIshzTvdKRX3FnI+PPvSVacRmu8tDHoSQuK1
	45nmGWt/neKRzpiMeBUN6UdjIukHXMMchQjyXEF680sFTjwQn2Eq3K2kwEtUchv0MB/LEfzXwzl
	ORDjcH+95ZgmgasVcHt3I5JgBwAPjxvp4uP0/P++5i8UuPNvEMnr5nvXZw0Sk+dCPzDH9acSxED
	jgXbxcEVD7bgjZwoGnYa7Atsw1AO87oGDB3RgwgFumoSo1ODamw63wJxusecaUTCCEbO6uEM/kG
	5wtVdi1s+FRX0j0l+tsT6L05KJhfO0brXCWs2lFudvDEQyGaURXALzXMzslCPPEyn0lVk//9Ky
X-Received: by 2002:a05:6102:159f:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7dbbeece8d2mr709204137.0.1797343291942;
        Tue, 15 Dec 2026 06:01:31 -0800 (PST)
X-Received: by 2002:a05:6102:159f:b0:7db:1fa8:e374 with SMTP id ada2fe7eead31-7dbbeece8d2mr709060137.0.1797343291280;
        Tue, 15 Dec 2026 06:01:31 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:18 +0200
Subject: [PATCH 2/3] media: i2c: ov7251: expose the gain as analogue gain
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
Message-Id: <20261215-ov7251-fixes-v1-2-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1579;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lsnrExZK+ZpgQslXGcqC2q4P4h3BBTz5btYIug7Qsbk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUg1Wd351tSpiR+kFcFwC86W9+YZ8HVcSCPvR
 25AB/JNLPOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFINQAKCRCLPIo+Aiko
 1VapB/9UVxAdiQDVxbbr3ytLueWqwPfk2E2VsSLJ2/XTklOQ6dj8y37m4iZkDaelSuWjXvvMf04
 9ocvw/3LMC+l3DlUJDoKqOgRlXFMXKboLuRMQkyNsfqmFNpfcKZnSKKLs5t05i0wHYkLQONflB7
 HSRLd5NVPCcKtSNapUeRwnQQcNhAV8bgXHKvThQwh/xMqj/dnOedsCk4yAUQldLaiLID6NC7xHD
 N7VHxHJnVmW+2R82+zv2RdzTQy84QxlqOqW1xpbUvbQOrr9i6cUWNE2/Iz6CvClJXRreWRF2qVX
 wO9GbfYUUyGbu+hegNS4jTNWoT6w21LZN2uXIZ+MUZHWbQp0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXy10no2RWjzon
 muikG4TzQqt2vkAvaz2bQKC6xfZL08lgihwPOX2SPdwstW5ylEuo54BHvCSeXCYJ3oK7JkVPoV7
 JbV6E3cf+AIztGD/WqfxRsgG7Vd6clA=
X-Proofpoint-GUID: BtW7TnTR4-J-gWD9eLa-wjyW5FdmzIxB
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21483c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=i2K6kODkW6aWeYtX_TgA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: BtW7TnTR4-J-gWD9eLa-wjyW5FdmzIxB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/gVKsXvKzeJ7
 MmaSBxrmbWQqVxwT2cptYdAHY5vIAdDLlEJg1Jt7BQEUYJ09pHSidr6ljhHxDxeHd2PMOdibeN7
 PdZgSkcqr+OpqnSu79NKsDXpaQi8mKeAh8xjJgvIQLnikIhuLC5dr1UQuunD0z0r1lelkvA5Z0u
 LEo0hjjTlITI+EVhk0e7/ardyvFGv7fsYgWL7BBF3+2800UHMU7exjFdX0GAIR8soOvYECM2x6q
 YXX4C67lT3FXJIdfPO0YTtJgqb6dVdEt+4zhnaTKqOEe3KtZ3QmO9JB47JYfEQtMx+CKB21T8zK
 kbIm5FWJ2byRjqQkDdgEtYe3ZRnEqs8C4BT8w2LuuYrNzVue7NdqEnJvJcoBrkvINzMKMqZJSc4
 4imfXc+5xK8ygxgN/F1OtmusjjrT93GdJFBWOcihvHwiBbVqqlJHkydV+Qu07qKNvjbudv+nJ9Y
 LFJZoCfQjoZOSyCKTvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

ov7251_set_gain() writes the AEC/AGC gain registers 0x350a/0x350b, the
sensor's analogue gain, but the driver exposes it as V4L2_CID_GAIN.
libcamera requires V4L2_CID_ANALOGUE_GAIN for raw sensors and refuses
the camera without it.

Switch the control to V4L2_CID_ANALOGUE_GAIN, as was done for imx290
and ov5640. Applications that set V4L2_CID_GAIN on this sensor will
have to use the new control.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/i2c/ov7251.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/ov7251.c b/drivers/media/i2c/ov7251.c
index f3264140c747..13f5bccc87ed 100644
--- a/drivers/media/i2c/ov7251.c
+++ b/drivers/media/i2c/ov7251.c
@@ -1052,7 +1052,7 @@ static int ov7251_s_ctrl(struct v4l2_ctrl *ctrl)
 	case V4L2_CID_EXPOSURE:
 		ret = ov7251_set_exposure(ov7251, ctrl->val);
 		break;
-	case V4L2_CID_GAIN:
+	case V4L2_CID_ANALOGUE_GAIN:
 		ret = ov7251_set_gain(ov7251, ctrl->val);
 		break;
 	case V4L2_CID_TEST_PATTERN:
@@ -1580,7 +1580,7 @@ static int ov7251_init_ctrls(struct ov7251 *ov7251)
 	ov7251->exposure = v4l2_ctrl_new_std(&ov7251->ctrls, &ov7251_ctrl_ops,
 					     V4L2_CID_EXPOSURE, 1, 32, 1, 32);
 	ov7251->gain = v4l2_ctrl_new_std(&ov7251->ctrls, &ov7251_ctrl_ops,
-					 V4L2_CID_GAIN, 16, 1023, 1, 16);
+					 V4L2_CID_ANALOGUE_GAIN, 16, 1023, 1, 16);
 	v4l2_ctrl_new_std_menu_items(&ov7251->ctrls, &ov7251_ctrl_ops,
 				     V4L2_CID_TEST_PATTERN,
 				     ARRAY_SIZE(ov7251_test_pattern_menu) - 1,

-- 
2.47.3

