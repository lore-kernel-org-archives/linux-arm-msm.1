Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462958;
	b=VYDWhDMDQfOvqYEb8AaKqjl6bEat+jkZDgUJ4sH8DkzP6kIIQ/0R0KC/vOsZEoKAxGDB
	 nzkeMoweoGs6Zy41mkkUVzFRHqSf9bRV7n34nmztQ2swnYu+zr/CKvrOxlgoPkOvQmSQk
	 xPCQFIR8uNU/RKcGU6VcG9BByQhzeUXT/Xs8G7qp9dYYcL1diJqefuodESvkHO3vUsqTC
	 7Q0QTvSGZ0+T7bR7S1rIi/LIPg25kmEWmWoOkfVIixecJH4Gx/zlSVwBbnhh8BXkdXEuD
	 s3YbthpeaKPh5kJKLv2QqvZyEbyVjDCbVcu1qdYPVhbvl2ZLblWLkV0vbi2VDLn0IOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
	b=QFzUa6ISIidrPP6HFmZnTjsEneQKbeb/dndFjbPqSh78qrSOtcxayUMfD8EZjEUcLdsL
	 4jXraHdOwmtDx5lHzk5cxlmtbUSesDGnOubHpWpJaZ8NTlhuMe64Pk+KdXzPIJmsaqc5Z
	 j+9i+tR4fYoUdlsCHdsHIxu0HFiB7UAliZSMS/XwDb7nu3BOYIm8o4UeYIrI5nuiKzWNQ
	 jbnWMCOc54c/Qyzf4uK6cDUTPyAoFzAQUib3t63UpVsQDUOJ5O0qkKTkqm0XDj/yqHw7V
	 zi4TC8fCDwwMSORGM85oQnQLsfKkCdb67fDasIgn0POnkL+hn2gv2c2bXpqmy9hxkeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESgxzdn6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUxr3pH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C87C606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C87C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ESgxzdn6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUxr3pH+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fEY325212
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=; b=ESgxzdn6ebRWaasp
	iZDbNJxzLIl439KxhfYgZXFW2UXU23d8Ktt9XEhOUC9HWaycZ+cMeKGeoCYpd6z+
	Xl3lXViNRd2CcZppNe1u4qaEUrkocBea35wtR/GHF09PCue6lkEP9kxV+0acW3RL
	qR8L0Xmt1vtORX+SpX8QNRztrii9D950zG8twTfBOzE0E+jGLVBCGIUF8/81mK4W
	fQRK18uNZGqfjA4iY9VCQYkULCu1V28Fl0zybuY5ImiItSsdID4Zxl0rIvMssEHX
	fqRh4zvYwyDL6vRaiBXRnOVOuHv6WxshBlzSlc1c/5LyY+V9GncvcyE3Yb9j40lY
	DzOwHg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abn1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:15:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so22701385a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462957; x=1798067757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=XUxr3pH+anyF/mmBGf92XIyT3qQPkzTKCqKudMnsVTb56zIbT3SYqIhwj2x9KHV4hA
         zsknONXiUxIevCTyogyLce2fCKOIwjOwid521OagEh34rEYmgilovYIbJX5dntM+1ZUF
         Q7oeOtRoZWaeTEZtRLSI3t6MaHLKwS26zrYBhfgYIbCDVfPOitDeW//MaZGPSY5JK4lV
         8OiZLvetzZDHLjhpGO8Z5ByZEzwOmP8S6SD3S/IaVW9thM+nKoI0a656NVvnIOQQPXm6
         E3PV68nibyad4Kuke/Cx2dq634wsNtwOkk3p30JTKoU+lu3YtyOoh4vG0+kn4QL5BzHP
         g4RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462957; x=1798067757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pBwjaxokkDHoV5ChZ9KkPhkWE6j/zkpyHcIE9JAgAI=;
        b=dUEByAuoSohfsnLLSKc/y1vdNYGCKfoJukahYpHUXfqcUtCvtzfjlXIcp7kcfWGP2h
         hRM2Qr+JyzUMR+dnGq9Is/KoWUGkRBU5HSCbZt2AUJ02HGbTdsXMqJpB754PXs+7zWNU
         4ZzOokUnOfSiZYen//GTlgQwRh3hQz5IDrKuUpofsXHlhGvSvkTjlmHT536sDYD2REEz
         O7blepw4X23JnABL6zu/jONyd0Y7pj6k68CC9thx721MAEODGXoHc3amwQJ6QW85djQF
         pilUqnKZHMhB5UCra9jO8GwBmk6egxYnBD+fRl06nO8+6Gw83tLx5fknoEtQLdw0mj2/
         eO5Q==
X-Forwarded-Encrypted: i=1; AL+hErFV9pRzjxJTaH4NXBhWPhgFbGRmdFQCeX3hK9Z2KkoAYrRrIKyKvZhWQtR+09iMMDwaq9j3Rh80VCcB8zv7@vger.kernel.org
X-Gm-Message-State: AB4q+uFxrQI6K0eUkkAwIXAIzFC5Flw7Wo2R8ST1z+I9P1+y9c3ZPo9V
	2R8o50mmlQt+ap1ejYUTbLYoSA667igcmriPwpMjhoQ4V1qD29JQYzvq+cpuJjWLPoToueh8Yeq
	LYqiiyrEnqlSlAm+ViqOPM+xn/cpTCN1LL28bO/SBhmT0EDBKUAok5y58/zUsOjyYqq8W
X-Gm-Gg: AZFdTZdtVTDB4Cd65hNQHyRUCyk+4cuPSCF6+X5pd+hzNeiD5efwwGNOGvpu+W1gECe
	lzFBHdor0Ij8n6Kra2nZguVPfPVCqZveesq1FAq8e7v+E4IDC7HKo7BbqLHCSzcBTRTw13ehOUI
	uLvOigAMhjtEEwNzOaK0qZhY+1yEu/FWoRZ62oo55Ra7a0PPlmqVlCgyTpHt0v5GM5NIX53mn4j
	j5qODhk29eaAq5QNBDvoQ3u4/gZBSP1QgJzSAxSbhJN+8+ew9xgpkosYxLOaSX9+GZdUr/M4iKf
	Oh6yqUi2ZJeoaOa5bqkMbqVxKwJZ1b9NM9yGW4qjtTbodsGSfzDPQuO9OdSZACjAfswb72AN4P/
	RCI/hX3WvwpY/ZNru+BD/YqAe6KDlB1KoicXXzweYWI8w3O/qLhjFUntD5ukDeXq6S2FCXNJMCz
	p96RLalR4OpZ35Gr84wUiQOXpRPdsHgWGQaIxDLfo/A1kH+FPdzt8dy/JlWJVcqfRaD/7i2RMO
X-Received: by 2002:a05:620a:540a:20b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94d80139e1dmr487924185a.31.1797462956713;
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
X-Received: by 2002:a05:620a:540a:20b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94d80139e1dmr487919185a.31.1797462956141;
        Wed, 16 Dec 2026 15:15:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:55 +0200
Subject: [PATCH 24/27] media: iris: don't reprogram codec power collapse on
 resume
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
Message-Id: <20261217-iris-gen1-fixes-v1-24-8ee658176c5f@oss.qualcomm.com>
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
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1648;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3WDhpjh+Im0GSDkpL3yxeSkYiFwdH9sCWbXIsvFpv0w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxt0sZGlPu9paEJqrXe+nw6ahM6YIOhoVFpVj
 2iJoX84xGKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbdAAKCRCLPIo+Aiko
 1WFWCACAuOwfJZYwF4NtsKmzJykLnrEmY24OM3IChhK36mLclJG3ECpH/yWm/8fJA+gA70x+E+g
 o7X36K1IZdvAeWPDiFJ2vXOznwU9JZF5LBYvLCb9WEMJeKgx1LnLJelokwJwW1zYocXfWQCa8WY
 wP/ugr4bD4ccTtGn7cipLQqMdFeEBKoP3KpdsdbNPYAGGYYtwNq1wvvDcY84ukbx809NSXquDbN
 Ym8cwYSsWmJq1HR8Czig3Mczug8HJyNWpmyVot7J8TzphcWSTw4xl52LSN2y/5NgtL0bkAVHiUd
 MnuISvO8lcxpPcLxl+eP/Dih++7FVCEHjI/rmY6UgT8oml5n
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b231bad cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=oj3awCtuIBH5lvURozoA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: F1c53WPoeGvpj8mjEfdbwpSjUVAqwULM
X-Proofpoint-GUID: F1c53WPoeGvpj8mjEfdbwpSjUVAqwULM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXzA0cG2SXb8KS
 yP/1pgT9FbspXvnfDTtsBs0SRyxHCMl3fr7cqjjc9w1on+p7CBPOGkkK2BuaGt4Lm0jVmkU6ewz
 mhIsXeF8UObC1TuIkRyWgVSXZ6dM7a0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX1dQIO+7tdjlS
 qswVVu975ulYvDRLAVLvx/lZnCVPJI87qllrwXgFBoDuP1i6++gNWHpBJoA09m1XRMm6OisN4M5
 uaHkH6vzx65ZYCjIoKimtbu1xa5q0UF7BPwQ7TREgqj/AVUJtkbSi842uBN0q6bKT+LFvrcMh1D
 HkuFBz5/OaMslh2COkn7rHNHLZiuZNbpdTKf+FfRj33gukbaxpEme8sCLIN7ec/YCjlbX3IxPlW
 CPUflPuA03u7ecy4pqiB5m7Tc3oDAmFWS8GXMbnE3+SQzUureFdle95pVoIw2QCzh3zoWMV0vcM
 mibX2VHf+cS7dtzpXik4CZo0Gm1ZKxYnqdmzuPcxIvH8U5d5GWc9YAMALlW6imw6MK2m4eWuRMb
 /639rR2Q+h8/RuedkTnrp3SVckIJDp1AjjJBwkcGf3B/U4hqJzw8V2VHr6NC+LDPD7mK1fOoluM
 wl1Dl9ShYiLeUySjhzA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Each resume sends HFI_PROPERTY_SYS_CODEC_POWER_PLANE_CTRL again, right
after the firmware boots back from power collapse, possibly with a
session still open. The property is already set at core init and
survives power collapse; neither the venus driver nor the downstream
driver sends it again on resume.

On QCM2290 the Gen1 firmware occasionally stops reading the command
queue during long decoding runs, and reprogramming the property on
resume is one of the differences from venus, which doesn't show the
stall on the same firmware. Stop doing it.

Fixes: bb8a95aa038e ("media: iris: implement power management")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_common.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index 7ae38a2d1b94..0ae3d28c9a2a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -147,7 +147,6 @@ int iris_hfi_pm_suspend(struct iris_core *core)
 int iris_hfi_pm_resume(struct iris_core *core)
 {
 	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
-	const struct iris_hfi_sys_ops *ops = core->hfi_sys_ops;
 	int ret;
 
 	ret = iris_vpu_power_on(core);
@@ -169,10 +168,6 @@ int iris_hfi_pm_resume(struct iris_core *core)
 	if (vpu_ops->disable_arp)
 		vpu_ops->disable_arp(core);
 
-	ret = ops->sys_interframe_powercollapse(core);
-	if (ret)
-		goto err_suspend_hw;
-
 	return 0;
 
 err_suspend_hw:

-- 
2.47.3

