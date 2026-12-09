Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822427;
	b=mEryQZ0o2MBUl2ETQLCBXnQDEynm8YYcKKLxEtWOxx6YUngmsEawRodqZdtSMjIuytPY
	 b+RextrT99NpcGDT37ZWs55tqMVJbWNmdxjLvKCEIjMuToQnkfsPwyLt6l/A4HXHSg7JR
	 HUiF2bvWL71JRiB4nc0qOKAFTTcqj2DWiSN0iK7V9a7AWiuvTlRHCILH3AOBnAqNzcFtK
	 Pa6Y1VXP6oj2QsTCDJHbw8dctTkpZkUBfN3PY6w0AXxhArfPIaf3avacmCE+jV4riOcXq
	 Hvm00x+e6TdFECTNsX+YY0B7nZu6LtNYhI9A9bgyWdVKLf77f4zHaMLRgp1MmpHs2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
	b=C6FbC1FwIFkCImyvrUlGRihhWSF0S4XD82AU4vum/8aosR3LCSyiMjLWUM6iS8+CjxEf
	 DxJ5GQPnDuJWj1K8OFabZirXuZQC/0lJmwLWnUbaX162ea/Datu1dkWUPxlSQi+cT0xMw
	 KB1+KHcYZvNnoiQWYABbXOWjrknTo3qf6MQeDCqJHgdy7pLqwF712Uw2N/qzCOo6+sJqW
	 S4LUloSmuwq/LeDooiuW+6BOS0XDoHRqQgWhjQax5v0xlCOB65agIOLGil+7DXIKnOnB1
	 GruxePIyYCa8groQrWvtdBLRKkwNcEIrKqsMAVlrKeDi37NitwU5hb5tA8f3XE4CA8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Gh6w/bq/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brB2IpJq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D6E606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gh6w/bq/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brB2IpJq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASEQs2324384
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:20:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8L
	SLKC62fc=; b=Gh6w/bq/PVpOA7VRBvi+FiMdDFKdjIoJusHfv1m7XMIOkDaZwIG
	jVrBzqq6raiptx+ISmsIBCX+lbfTC9k8CEYRC5yYfPisHEZDKI25C3Zqije95I3H
	IxuUdr15SJKmec5ESLM6ywxugrqzU6Q8NLBu7GE5Qv1VVlw5VpYKWYvndDUYIt3w
	rPlnVUmc9OrrV/qb1gmX90ddEkO5iuemYFLCc0UYQgsAF1mGRVE5X3H7dNQGbupW
	vgRajO1sutVhP3yb2Cdc3kKU/3bOVyGAxB2aYV1GA1f8NozkNqwLyLDuiG5wV7zb
	IISiiZjqBy5FRpp1OLI1dLoMUzjI0+bQnSA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhefs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:20:25 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so1744023eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822425; x=1797427225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
        b=brB2IpJqCRXrNoxl5+TKEXvq2dGaj0sbALMA5VLUS9/0rYKBQr6FivIYTVzw/zsEsL
         7hrUijapmKHuREIk2XK5n7ag2eA4FWd3yWRu2aV4h/DhbedY1hLN45jqafZHiENQCtCR
         kIIH2x2rCKFB1TLIi86pqyUXp9f4I5eid8xnXa/Uzl4hpCgDZlnyPG/jXdAeNCSFKKIO
         d7QuwiRIy8Vy1X5p/edED+iv4SfJNwJu3G5ftcF32j+BKj9C9VJK4P/pTIX1cFVbppM4
         qdVFbzV7Y1i2KvktnH+oATH6h+AMd/WtvCpKbSu8aIlrsa8psoOfpE8iTQAqrmURw8JA
         eCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822425; x=1797427225;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nghvDBl5fBedxo+12k5v2W/izwSutY0SV8LSLKC62fc=;
        b=kHSWOd7VPvn1mTZ4VNnWpc2tvEbsFWr6no7pdSz/zp0gygbr4haSFBJ0A0Cgy3DD03
         z5Nn+BA0kmN1d31etKzTZoOSz9Mo76QBbU7IIxDUQsaXqfAFICthy2B4q8XljKD4Iqkq
         pJ2pE0oRFuiIIiAYNDJ9c7LGe7vULfiYpd7BrHO3UkgXd1uc6DENkePySLUp2ofNeQzY
         KG/ttWcUZo91sTN9IR6pxhakB1PGz1OVYDNF6D5jAyX+cdZgSfyv/c1l88HdgkG/fg2M
         9tCrNB8+yUvPaYWz0FVmTDjfy2V3+cEQKAfnqliovKSy194cZw79kWz5h/yfhjY0o93k
         3M4w==
X-Forwarded-Encrypted: i=1; AL+hErE3Oj867GhmyLd429A79us+zR9eRGymAKY3873SfcNMLrN+d8y70DBRmjWQkaJnZs8rzjMR1hJ6QgjRl6dy@vger.kernel.org
X-Gm-Message-State: AB4q+uGnrdIsRDDQRoUmP2AGhMUv87EpVQSXf0njzWVJpdtL52ngMQDO
	kCKu5RfZ6PEP0SiC3bLBjdUFCQGcgwMCTz++Pwpjtk8/r0nIVyttAjGgpwX6MsFrdJQWsuKi+0V
	KsRXvQGxFWlYqQQVWocdsO5CxvrMkbZeh8KZqCZ3UOoQ1S3G66c9QjiZaeqlwAN4oT+oe
X-Gm-Gg: AZFdTZewtMuavb5zzH7ncKLwdc41EmJXX7nUSYVrRNDg8Uwii82/iMipmufgjUCZ8CL
	ftNVAZoTzpS7EYxOtufoGQQENjOcGpuc32d7cvy06tGNPJvbfwo3CfELBgCdcVV+9FcMK8ES1XP
	hvZhnjlbuyE8Z1kzc3odhm/xfIwrLeSJVAiO+aADfNEmx+Cv8vgnHwrHuS8jX31GAsAOGsixBcy
	Yjx3PCeZRC7YZ0gDrEfimC8M7JCu4wqvfEvAbx/OoLVeO4EwEuBLVf1clP50efsZ2A75Os2Jkun
	NfpXPZCvGIHLh6aupdiHbuV3zK6x9DTfaAkPmWse/NZSe66qNPs9Z/hy0Nwlop7xo1zfYU9KrDJ
	1s1ByGpHq6TRODNWV2d+W+OQLLFUOAYCMJ25hjfAWZXitJZIVQgLA7s1cxR595tOwSU9IAFSpRS
	FE8Lt81g9+mLB+Vtny1OiLZbhATJmWheeY
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2847029eec.41.1796822424533;
        Wed, 09 Dec 2026 05:20:24 -0800 (PST)
X-Received: by 2002:a05:693c:2a0a:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-389bc40a3bamr2846985eec.41.1796822423717;
        Wed, 09 Dec 2026 05:20:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm18637161eec.3.2026.12.09.05.20.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:20:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] drm/msm/dp: don't skip the EDID read after detect()
Date: Wed,  9 Dec 2026 21:19:35 +0800
Message-ID: <20261209131935.604069-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Ut18NN9wpzMy_INR_C-4ULwtM0nH4BJU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX+g5ePK1T+ptw
 fu/T8eqgYxPhEj+Hxy+vE3Gwqp8JJPZp29CuW6V0Gi5l/s+Bc1FRGdyVtSn1AihZRNFEAF8VPhF
 OnLqV90DQotrg2n3fzSYNT6M2XNCkNszTfkd8bFxbz7dGR8ZRPINCKYgHEmZZUSakiaslrW84j8
 +RCi94wHxh5Mf1L4AW1cGCZXuVjHBk0D7C5grSNXnY9rWg7uWsFG4uYm6mWqw7/8KyT0k4f6mjd
 QHM4puCIFMkGWvWAbnvKN3kCMu27DYYHgICIpohv9NTAnwFexqJ7/5toQN35Rdv430VL7MtlTaX
 JyzwREQuDLHcFWKg9zfS8x8lGngYj/a32bgArD3E44/SAIcgcTX0E2tTDZSbhn31y1+WMXtrZte
 xplIG1Flsh3oZNPNJdIFtVqynB2zbZoD5XZhyPWbOWTmh4tuTHYW5GeGbSdifWo+urHdSgz7Oaz
 eHN4YjwmMUNB2o92SCw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b195599 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=e_a1TOhTg1W6eA6P_rkA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: Ut18NN9wpzMy_INR_C-4ULwtM0nH4BJU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX+68+6ZVUkKYb
 PxLiuq9zXhPsv2+Jr9kb619ilxdZc5xs2UGFdtNCZawIf0x/f7L1DuQqpNvvihgNyqh6KaBHh15
 TF5ZB2kKgj89qy8dSwWCHkWXKJjx15w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090049

drm_bridge_connector_detect_ctx() calls the bridge's .detect() and then
.hpd_notify(). When msm_dp_bridge_detect() finds a DPRX, it sets
dp->plugged and keeps the runtime PM reference. Since commit c354a5ff0cef
("drm/msm/dp: don't take extra references on multiple plug events"),
msm_dp_hpd_plug_handle() returns early when dp->plugged is set, so the
following .hpd_notify() never calls msm_dp_display_process_hpd_high().
The DPCD caps and EDID of the sink are never read, and the connector
reports no modes:

  [drm:msm_dp_bridge_get_modes [msm]] *ERROR* failed to get DP sink modes, rc=0
  msm_dpu ae01000.display-controller: [drm] Cannot find any crtc or sizes

Skip only the runtime PM reference when the sink is already plugged and
process the HPD high event regardless, so that repeated plug events still
don't take extra references.

Fixes: c354a5ff0cef ("drm/msm/dp: don't take extra references on multiple plug events")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 5afe2b4037ca..cf774d7784c3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -420,13 +420,17 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_display_private *dp)
 
 	guard(mutex)(&dp->plugged_lock);
 
-	if (dp->plugged)
-		return 0;
-
-	ret = pm_runtime_resume_and_get(&pdev->dev);
-	if (ret) {
-		DRM_ERROR("failed to pm_runtime_resume\n");
-		return ret;
+	/*
+	 * .detect() runs right before .hpd_notify() and already sets
+	 * dp->plugged, holding the runtime PM reference, when it finds a DPRX.
+	 * Don't take another one, but still read the sink caps and EDID.
+	 */
+	if (!dp->plugged) {
+		ret = pm_runtime_resume_and_get(&pdev->dev);
+		if (ret) {
+			DRM_ERROR("failed to pm_runtime_resume\n");
+			return ret;
+		}
 	}
 
 	msm_dp_aux_enable_xfers(dp->aux, true);
-- 
2.43.0

