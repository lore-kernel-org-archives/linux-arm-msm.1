Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354334;
	b=5V5/+cgkRP/6kR8r9aZ3HFzZN/74aA/qMPS9hFRbJwEMjY9X9L72h/kwZhQlECmRRt/R
	 dXQn7oL34PDqdoH8MvPMjMfSFxgucR45jQY6ZMy+aehRijEJE2iFlRTPgDqzyI/J2+GeV
	 Pv+p1nv6M+8L99I+WLXhPjd4xVV0g3objX20VIUsRF80fNFW6wtgcpZdAetblMnaMHVps
	 mgcUfVcUb9r58INDnPt2SXLLty90P40MVJZVWVFJ6S9+QbUsQcPYHQf86O6dPmpFyibgc
	 gAqnNKalz7QUfWzmYvxHkZ6uSvCkqElYepJbFNh4jaVCiVhrvGisfGs3WYYNicoKQKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5OrZPAlvw=;
	b=T1GRG06CT7crAqQLCINWEEKAg/4VWMV9/CoP/J8o3+jQjhow4VOzzG0qO8ftBaW1DUTv
	 cV5GYZ9ItnH+biEOXS698agVUEzDU2lK1LV5B0aX82yzYVtxGyF28cIiATtUuff3XPlaV
	 AguZ8WJxc62vcaj1njdonQ97s3RYVPWfStMmuBEZkDLGVFvLISn4b48DoCxw0/Zen46yV
	 EsbNOZbxz1f1jDXRpkeXmuhy9QjuCAJtii3DhhyxBRYpmMKTPR/VTRz0cgzBdlK+7afhz
	 Y1kQ+vGn+ph8RYH9cAcLNWfTo2EkvtwLBdv6MqwbI1N0qafvZsMdbGM0BPTMLewlW6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR7iFJml;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xb+1bN5g;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537E7606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lR7iFJml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xb+1bN5g
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwwGc3110043
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5
	OrZPAlvw=; b=lR7iFJmlnb0I82EhkdMUUBD0+jynfCHjtfnaBnL80u8oGOOU81F
	SYrcvm+u7Hj7Bym9AOdHb3ntMoJlDpYvtOnL5lzQ4bM388Anm04ctkS1dkKf6iwD
	/igYLp+GLmiDEbIaNPI4Z5EK0km+8ml7ZeFyM/S1YJV1tsSVBaGsQ7nglkcUiOhi
	qc24itftzbg9f/OAnh+dG6E9nsGW/xnK3U6J1td5MTyRjl4NM3iWs5zlcvoqUHLS
	7bvG/sEDthD7vLwnW3Ua4Qb0V9FImz3yT/j1bNCSMuMJYrBMuaDmVGvh7wgBwxiG
	jTooxGJt5Lc1PBE1xfu/j4+jL5w+jj1yaLg==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy433ba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:05:32 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b50256700cso14947007b3.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354331; x=1797959131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5OrZPAlvw=;
        b=Xb+1bN5gsL/cWOTpNnx+FF6qjk9iPKUfZfL6th28ssggUL4LoCaZpHjTvIbcBDzEz6
         XL1/qY/HNcgzXdRoNFSndJ7FRLVgOnjr8rISwQ382P1jUOTowLjVvtX2Idxe7DYUjUuu
         Bq3kAaPaSOlkQjpqP01vEatuUY+GP4VmhRnjWjG8Mb4YwOx6DJ5bZJI7ybVxh+NEs2xw
         iYvR3m7+6CADZo+aBkdUDT+XuLFRY/Tf/oFDaTAGbkLQvTzX5Fxxzjc7feFoZi6Tazqc
         2IxN+b3zI849ZYnIfe+4xIlwyum9vLuxlW+ehpqzlZW7wwNuFqR2xCgfswMmRazAaBcj
         t3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354331; x=1797959131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MW3DqSGNXltKozLwlFWNNRFQEfwxS5ZVYs5OrZPAlvw=;
        b=eMsnhuQwtIR97rGZpYXapeNlkny1GXY9lMC7mrh/hpOfY1RbTTkECm/I38wXyrNaKE
         /rb7RQOcwlJPKzOxmc2LeQDKUFtIcSIL2muZ00kKk4HmGn/2BtSGry4bzRyf1+Awrfra
         ebMya11p3IKBI01c4T6DVnHuy7Hy/9LAYcN5Hq7m/B3A9NPR2qQyZXKffFMyjxnSmCjL
         ptBv1aDZKrHRdY/DzlAZHck+b6qySZsvBXZ7bjI5SMrGlLwzInjwpp58eTYB1mxhc3mF
         OvMU2zlsTszM5dZyglRWw2m9cg1Cf/1aS4PKMNSntBRPjK30ZNMITmmnJnY3jXbaj+eH
         NC7A==
X-Gm-Message-State: AB4q+uHZDsYMOF/qEGhWjBatmjZre5cKKw1TO4OsyU+7W3YluHk26IHV
	NCVZd3amJ+VLolDOWaD6/gcscNfLQK18y1yR4/riskjP5DYO/IIFz5nI2LQ6vOM614KGLGFRDFH
	fxxAj3WeqnM0KV41GX2DkryUSwN2jhN27mRGu/YjqSURfapue6eMlyao0RT7QDSZ3wRxM
X-Gm-Gg: AZFdTZdQ5Tuv3YiJwxamzZ4jqUUgH6S1oq/z2KwZHvoFAVVnm3S1qWkcu+UES3LcXHA
	Z49wcjxSckinLgOS2KIrAue+44sdTdj0rdjV/YD4FUIHsn1/MkQUX+oowtHugwdqQQlA+Urcqju
	kF3ow5I96kuamVdQFIVlD7Jcboxy1rm7XO/MV51ttmLbqP4xllDd89T6/gBlxPqeHFOXXlF+Ob+
	A+7PhvYZYKsk1QCKj42fineDE4tg/bIbEYhNLkbNlFVA8rSSEN0cn27La7Ol+97/pz4RhbDP/LQ
	W0mFAR19uLTcwORWI+QM7b6/L+SC398nxH6TqS2WPY8rpQRaIzF2gBG7+/zSathqt993dSIdVop
	oSyMUTsJ52Dng9POAx7raiKQ1hzbSYS0OpZCrLJ3jOqU/C7+ylum+dmQyZTZEqcyTOGPuqzlkn/
	vKMiHkiIu0oFD/j6u2NT6rcsURyUbyHBs2jVcctip1PgSU
X-Received: by 2002:a05:690c:a407:10b0:8b4:d882:4a14 with SMTP id 00721157ae682-8b7a534c7fcmr8429657b3.5.1797354331047;
        Tue, 15 Dec 2026 09:05:31 -0800 (PST)
X-Received: by 2002:a05:690c:a407:10b0:8b4:d882:4a14 with SMTP id 00721157ae682-8b7a534c7fcmr8429477b3.5.1797354330421;
        Tue, 15 Dec 2026 09:05:30 -0800 (PST)
Received: from x2e.lan (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a846316esm11783577b3.30.2026.12.15.09.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:05:29 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Subject: [PATCH] drm/msm/a8xx: drop the Hawi GMU CX regs that abort on read
Date: Tue, 15 Dec 2026 12:05:28 -0500
Message-ID: <20261215170528.133894-1-tyler.baker@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21735c cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=9sfSWUXH4CrrBqCxEskA:9 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: LWa-E3KEp4T-5mwaWh37jhzans51upw-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfXw3mhJUpTngvT
 1Y7MosFrgRCZs7h3Z9PlgMVQB4oTidAkzvmfEmko3eAX1BtVovR9mSCt1jIJakzhTXJTKrT1Aph
 pKggsSXQgRgwHCoDNC/cFAPhcle9R1A1BDPwL8B9V9KWhwGalwzPM+Gu10L3OV9+NZLyTsZhlE8
 mWQtPhiZr0y6CuoD6vTp/u0l+8UINkTV/GqxCbGnjfY4TYRw2XUa7oCzyjmy7FuZO8m1fPs7Qwf
 +gQI45uaaz3fdDlV2qnQXnRDSzaS5eIAen6WyvlQsnbpLpZTgH3DXxsr+fpXexxoSnPSBtrGFJN
 nEk1paUD0gMJ10CH6MsXlvUXLffDJFlq+eoCTg3bnBdqXagRFplMl1Ib+W/DnSn9pRifX3UbhL5
 JzgbPlQ8eNDVQ5li5fezkJJ3JXEPeqU3rDxjwHNXta7uQ6pymHRU960Em3Hw00Lx2G5nBTBfz9t
 02uGMkS2avgEDv39B1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NyBTYWx0ZWRfX4g5eYaYOAW84
 YKZOi7TVtoG+BKtHVCeQq30pSBzIlA540GeGvj0P0WY/RvI1wH+j4jiFc86HsTCEQQ6qqt+YdxR
 qI6s9fOcbakkSKH3ZbKiaN9Mk8NrwLc=
X-Proofpoint-GUID: LWa-E3KEp4T-5mwaWh37jhzans51upw-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150067

The Hawi GMU CX snapshot list ends with 0x20415-0x20416, which the
downstream firmware access-protects. Reading them during a GPU state
capture takes a synchronous external abort, so both the debugfs gpu
file and the crash capture in recover_worker oops and the GPU never
recovers from a hang.

Neither the KGSL gen8_11_0 list nor the Kaanapali list reads this
pair, so drop it to match them.

Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
index c701b74173ba5..b17b3ba2f4ecb 100644
--- a/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
+++ b/drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h
@@ -537,7 +537,7 @@ static const u32 hawi_gmucx_registers[] = {
 	 0x20304, 0x20305, 0x20308, 0x2030c, 0x20310, 0x20314, 0x20318, 0x2031a,
 	 0x20320, 0x20322, 0x20324, 0x20326, 0x20328, 0x2032a, 0x2032c, 0x2032e,
 	 0x20330, 0x20333, 0x20338, 0x20338, 0x20340, 0x2034f, 0x20378, 0x2037d,
-	 0x20380, 0x20385, 0x20415, 0x20416,
+	 0x20380, 0x20385,
 	 UINT_MAX, UINT_MAX,
 };
 static_assert(IS_ALIGNED(sizeof(hawi_gmucx_registers), 8));
-- 
2.47.3

