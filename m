Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529878;
	b=48DsjvVWE+4mMN4MOL2/TDgphXWe5tABOitmcvkVLCcDjCmHZtXaP73tm1uMZIhupJSN
	 YBm4xqtw/NPXHW/J5QAL39Umo+UeUPXko9uQ+81bJh/loe0E1gxSYLacN5NfmS8ZK3I+O
	 7BdwIQzyhRacRlAbknh3p7/ccM9wdNfpDDTnA/Yd8eQ3t4FVTNUf1JQ81LZrDH+dGi5GG
	 kwSc9AIR43Ry6+QMlGXLUmNs10H2z+yguyYg/6VsuqM5O401jO+7j5jJceoaLL0d1SZ2O
	 BLv62PmopnMLrcOSTddkhLbCl6NN6pfdTeiZRy2mRKLWIA/9KZuQx6jjQYF2I3cgMeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
	b=ngwPZ+zRwvPwBp8SkMurZrYPwpEa9oZnMLqHwubsMblYQ5A02d7t0TIVCyt/b9AygBLv
	 se8xQHFfq3lyrmBfSdEehnCKxfTWTERIyx+Oz/fpksOp6dxirOm591xHaiRKDasDnqECV
	 U9Ulkr+lHeltS4qiPD6XLE3Lx0Nl64dY6lvv0VVKToXCLGHRshl15CKtJN5bo+poPyiKk
	 EyhgZ3OJdLSHu82yk/qcR6t+REU1Yp0OCURqcw3d1E+sW+jYDw7FVxdliNMsGAuAKLvIm
	 c5rzuyI3aBDKPjav21rF6FhiYV+4y0SepV/EpagyF9G03M6cDucRCTKCgGMOHfqoIhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A76C606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A76C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=esJLCedU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PYEqRfZ6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3m9Ka1016515
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE
	5CpNJ+VA=; b=esJLCedUYpSToet9Y468Z3C33RYDtxmgzAoOkqMtcalYoRbAQdk
	qp8z21PJfW9HaHNxfS1PKiPe26Bc8ln4xkjzPS9E+anx2ZcGav/KdJkBDiM/kf5i
	C7w3Be9ujMydSEGCC2tOVDGHz7L1u40DZEe7YQcGSDrSC842FQyFHe3fkKc69xg5
	+I0XBjO+sywXbFn5hzpECoiFlIdHLkN81ZR5WqkgV0tRA+3xwW+rD0CgdekX2Qe0
	7JtmvSVz6bjM5J3wIYg7AlawTurqqWjmfZWReMyYEImgohjyeBaCgjvPW1zN+u/w
	bxbII3QjlUNUbyOWgalaYTagfR+6CIF1iNw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd24s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:37:56 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so7351360eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798529876; x=1799134676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=PYEqRfZ6R9Q+tXhKqIsaWUWnzxBLrZ9Lb9BUjtNyLDX7zJMPP/D+hlHKYsMhlmy8nU
         MtGfp2EivaysEJoPP2uwI9jlCztZej/jgV2FjJgvEyHy3oSpGcCrJGpJI1mdTL0//Zaf
         +ch3Wa2xxqr88CBDWdmwQOsmc3wPd61y/s0RS2+YnHkZ4NgCL1DlDDZKuACoA8agppUB
         AiHdFbONfeH9EEtEVUHERcRVlmT0JewRLfIk285rHWP48cNlMmV50gvVlgiDF5FvEJg9
         CXBhisrf6MG2o2mr7cdZhTi4vOVUcrP8Jm7EbG2AdRftGXRBTG8lQ4NjXZbLl2C/x4Kx
         +Qvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529876; x=1799134676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CEGZECpDLsqYWm4rW3NQBtCiZNtLa/pohNE5CpNJ+VA=;
        b=rXjMl9gl2iVxJP/MAzJWHHJijE23e/GEwTKPnAZkAJRdKsRTtU/XQ5fQhAhX+k5CHF
         MSX6to6VkR+XTEUoc3zXGkI9XKl2FoAtjMKNA5yOo0bv5kUJpZhxRve0nNT9qRUKi4b/
         jkbimVnGlkrzJFU7wpZuavkN3YKiLgahpwRj8ru8kAeWA6tH+hWcGP8/86mgTuaBriyk
         TC7flBZ/CcqxUdmkDgkYRYh1vkW9s97xnPu1ni67sgnzfxuyrO8NrOgtweQIgFVgjpci
         7nvEoFV/+pMGcJEVkMZYyUtEBY5sN4CymBypD3296xsz6LY8wqnWyPra20jyaNldq/85
         IQBQ==
X-Forwarded-Encrypted: i=1; AL+hErGaLv7kmJ1qh99sx+A87NFYUdmok4GUXWgQsi8PqUOEugwhH4EfQUkLaCuW8KT3Npr3Flab8zYHQcxaSFFF@vger.kernel.org
X-Gm-Message-State: AB4q+uHS+Gz9aU+T3DY+m7rcK0WoXvetxFLbvs/ANiO2CHHcrNKf0F1w
	aBbOYJb852ViXhosmpAA6qukcZGGZ0GV4pQEyJM+0jlcNl85WfeIbcTRlYY1z4rORgsL2PslK6B
	RqArKP5ccLHme5yGc0dX7oQ91VBCDSH4aLCgsQK/Nd13IMOTP67/48vSpwQGt/ytJuzVj
X-Gm-Gg: AZFdTZecv5eCQl9e9vDjsvopfCEEuBy5goYkGuC+67qVwwF1SCDpXhQcKm67FGrnvmU
	hZQNJx4dzOZoIni+y5ulHKw3gETlS1D5z8u5MownkhUJra5JCwt5neGl21/ZFkAaAgiQeYN0Wb6
	Shg8nxH8ach9VVSjiDnN5TQHeb811Apj7ZZ3rcavL8xixPAqEIDmARONMJqcX9Eg5JbqQSVWA5p
	WpKjlz0N0wyP8LD+5eatQSp2DA9GtKPAFM9ROVu4r8oAIvRPkczCG3FDPNo7dYo4I8bpvmjbCIG
	Cl0rVW20SpH36tJ3tavQhZ+hAovg5WQP8r00wuLpEejY5eFh/Vc6JUXYBrAh27TTPCfHkzA3kDk
	98fvI63v0Pt37ZJd36dfbGiX4/kK1E04KPnL6k6IKD8pz8S8zwYVyFmSwcXUVqNt13TKTMOP8jD
	yRiOSc6qunJ5kY
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038846eec.26.1798529875701;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr31038812eec.26.1798529875064;
        Mon, 28 Dec 2026 23:37:55 -0800 (PST)
Received: from hu-akakum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm98839025c88.8.2026.12.28.23.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:37:54 -0800 (PST)
From: Akash Kumar <akash.kumar@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH] usb: gadget: uvc: expose frame-based buffer size
Date: Tue, 29 Dec 2026 13:07:35 +0530
Message-ID: <20261229073748.821892-1-akash.kumar@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 0wyLQMEyBSvGby0kVg0oXfnnkatNVbXQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX9bofRWcjJnTf
 hA9Lg9l3mZrxj8vvpWjft4smxONKK6JYcLcu5BVYItr9HrNr13tBQvOKsKzQCTd8kWYC5QZhJLk
 pJCAtqiFfylC0s/eznKIJGaHWfo8Gvw=
X-Proofpoint-GUID: 0wyLQMEyBSvGby0kVg0oXfnnkatNVbXQ
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b336354 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=UBqoR1f4FFtwBOWDHVsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzMCBTYWx0ZWRfX5pnY6Zo6IrxS
 Xguo/i7mDN9/3o4E7mZDmhUZFJM9s3Yd6vUXlQY0eytfs/KtChl4/qBDsGnPTDXwVhiYhb1NbJL
 e15QlWLbvUYKi4w8uZeu6HDMgi3XvQHPSZYRjazHpWoJ6Gp2Ys7mVZSeVvZUvipQvojidBmS/Wo
 i2CI62X1lc6YY2g8Ljt4DyISBKbnk01lf31kPuCY4BNS1FzpAsCLYFT0pZTOla2t3ig+75kjDhg
 50vddCijuu3wOYx2ob/XFRctoiq/OXtDTfZAxisdrhHPuHrOcap9p7OZZWxdDYAMdIAI1ka/zZG
 NAE6/l8NA0qXzhSH+93b1bD6DGyMMHxoHQlzvhZVKTVEzuiHUch7QVzWU5WONe+dE1ASNK2IjXi
 aaxcI9ruArG4m9iehlP72MyAutgxDEfelc0Kd8cPBKKj/Rtq1M2gixk7bSpY7pqBBp9Kep/giSg
 EnRodPOxeqy//pL79NA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290030

- Issue: The frame-based configfs group omits the existing
  dwMaxVideoFrameBufferSize attribute. The platform usb scripts cannot
  configure 4K framebased formats(eg. H.264).
  The kernel keeps its 460800-byte default, and userspace applications
  rejects larger encoded frames.
- Solution: Add the existing frame-buffer-size attribute to the
  frame-based attribute list. No new ABI or store handler is
  introduced.

Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
---
 drivers/usb/gadget/function/uvc_configfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/function/uvc_configfs.c b/drivers/usb/gadget/function/uvc_configfs.c
index 8a54a227a770..86eea062a704 100644
--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -2022,6 +2022,7 @@ static const struct configfs_attribute *const uvcg_frame_attrs2[] = {
 	&uvcg_frame_attr_w_height,
 	&uvcg_frame_attr_dw_min_bit_rate,
 	&uvcg_frame_attr_dw_max_bit_rate,
+	&uvcg_frame_attr_dw_max_video_frame_buffer_size,
 	&uvcg_frame_attr_dw_default_frame_interval,
 	&uvcg_frame_attr_dw_frame_interval,
 	&uvcg_frame_attr_dw_bytes_perline,
-- 
2.43.0

