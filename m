Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341591;
	b=d+A0aNz+kRpB+mGK7iDYvnpqZQYstDtb3eJQsMhSywnXl+EveUQwcR8W2wPrl99ZdyaX
	 YndOTbvYMIiGxxqdZvjoapExPGnh2ydXq6xa3ATPZzyrkBsBydR3A/eKueuGUbJSod7Q4
	 pRyrXf/coDZ8f8TLCJahNPWLrD2cqSQVpB0tIVbdj8ptcNkQe7JGRNYOISsoEiLaLyYm2
	 04qo2wmKp94EnNveXy4rbMiOPDUJnhFI+eLQoPafn6MqMKiYnGNkJfpXBHUERBektgqqK
	 WCsaq4ERl3eL+jFnQY4EMfXFUHMzT9mzc2TMlKJ1rEuhz+Ld6rB6fp84FyEpK56a2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
	b=cST1NvVq8H9iju9UI80A/yDGD56W6wzWvle+6dpwEvkerwaYxXMXzRnUHp7ilnOHG0e7
	 576s2TAJzqIv5gIiEHEGiuCm8ovbG4C99K4lOxSWgXFS+C+GbhckXSqh1uLzOfS7EMUSm
	 ISch5eFyDLjvR1wfhf7W5MxqVmoiE2rNXVtCFfIEhkDlpf2p+HkbRlE7GFcvMZ8oyIQ7b
	 vuwEt32AANWImV2QBFDJ3iFOkxjQVjU9NHHTDURswl3JjUNhRghqtT8ZifLs81mAP14N5
	 CPPpZkmpAArG7wjlfOtdDqoYImPZ/c+HPTr83Wg5BC4W37bTB0Vu2OBh/QJewKpHj5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93947606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93947606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ef0l1v4G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jol6HKTV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD16P13191592
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=; b=ef0l1v4GDq1Ieta/
	CVmMl96kAV4gsjcN9wCT/gIdA8C10Cxr4FZ35IYzOM6W8osBnlNb7gffsQeupINI
	uDPg9ZfxGrVen2F5UnFKqgzMuN0Xw93rW00DYCgRTF0yFRB3EBPocdv5tqclGMWh
	SPIbPsLFew9rNdwCYt2xblbAjSOgg3q2Jb8XzeGNn7ULsbwe2Uj+s71DVXlq8NWj
	/ejSMhcyklRMG8rkf3IpDElxNJZ/3l0fsQcXlbIIC3Or/nl4j5AYO95P+++rml3E
	w7WCJ+DFnJNllxrl+IMXK1YeOzkyukvnsBkFhaBtE5VG3E59CLAXLZGIVG9yVJuv
	oyRlvw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e1kmt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:33:09 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so674772b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341589; x=1797946389; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=jol6HKTVe9mVBBfA7TZpbdfwmmSCrPlwvH1i0xAkSHFOU9hlPUuQPWj5Xb/D80YC5y
         wocXV1hGC338oLtUvt6wZ6+c77wQ34ijf0JaV/gLFV4xIXMyV+zgBsv5zay637TgCBMm
         badn1jIFswux1m6XqO6NwAAFTtR4TAuJL8pQg2rD/8EcCqyATLVkO6GdqzAfUA/PxYWn
         ohoMwbvM+sGw7090I4L3ftY11u44V6KNKPQLyaUND5FByWLXxfmkrTRPhn0hWsYqsfwM
         DDWCVCkzogJiGfYPcQ94cRXvqbIAD0tdpPDszJdHHoYTSYoQAr4fIwNXqbtZTQ5R4IRy
         DLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341589; x=1797946389;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNGhJwF83wiKtiwz2DCk+P6LkhTto9wZlInELenpmfc=;
        b=KDy2B+NK5K8OIsAy4ufvNusPlegftXh17EPBCGLsGFx4Urw3TY5arZ1qeCMwqpaFEk
         7wTXXcutNxWA/YWzMnKrHRGT8Ef0rIcCmVWRGPiKqaw4UdCycqXlFXa0rIpPScTyBYkF
         kr+SVVKYzbfdZAvd/NUmAsCaEffoUauy6vx5RpCcmDVLd2UDwv8ETq50gL0Z6hs8Sn+D
         qUkzAlZo0DQzAzcwMsxQOnfo39RfhSsjzzlWRL/kFVC50KnuYzC7nFpivTdNBPYY4rng
         i+D9yWC8ccEKbBz4kT9xYC1H7SoFALJsQ6oKkDIJhK1Al6Yr4nQ3bo6exrxr/OWbW3kh
         FtxQ==
X-Gm-Message-State: AB4q+uHkxTnkSelGc2EhZ04w8N/8th+OPd3qsI2atBawK4Fj1FU3ygBQ
	emQ27d91BGKC47y+NrBxPVoIEcgB/D6xcv5QXlwijN/1IqamI5hO7TH0I9R1NBERV8vSUIiHd2F
	u7gCuTf7qHGV28pymQXI1DHF0LxRWHolQaAaNQv3TbeqjxYh1ynNklU9t6laQPNPHoWUa
X-Gm-Gg: AZFdTZdGgMGd3g5IVdcyNUCqXDsap/f4IIChKwffZOSz3W5s/xrwy20y/xxrA9prqV+
	uA8O737k6kHwylFCZNpmI0Pt9fp8EmlBv6TRnB25hqkLwLyyqKQEj4eAUus5OWgEzJuRhTLRx1w
	TydE55IQxI0pnMIY4Sx5fDxo7UmTCX7g8SQGxuhH0kF8UyjHqO05fzWTNSUn0BbB80laPWKS76+
	HJn8CnPVYnu1/rmSICBwc2wkF4/l4bDmtpeLeJFdEMc8MGgsXSsrj3rZx7/AJuH3L2reis5PfaK
	ROqTss8vRp2v7b9vQLAyyUAW4PHRSAZ0y2A9Sci6dQHo2uAmVarGGA17Ym9gk5cMcsPNnxJso68
	vQ/iz+aIPa/ZAlVAJEBEWUPERC+pZ7nrGe6+Ge6bvc7P5KxsBzjvWC2OAChoGhF0qF3MepWt+Ig
	==
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1431023b3a.14.1797341589142;
        Tue, 15 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6a00:414c:b0:8e0:e24c:85a9 with SMTP id d2e1a72fcca58-8ef3c885c04mr1430990b3a.14.1797341588577;
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:08 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:29 +0530
Subject: [PATCH v2 04/17] drm/msm/a6xx: Reject malformed GBX RPMH tables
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
Message-Id: <20261215-hawi-gpu-v2-4-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1132;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=JqXdjts41U3Uy+o8n1gMWUnuurat7xiBwqAmR+nhGNI=;
 b=AM1OJsKvkCPVnw5WPhXowl1arFDlDW8N3GdmQ8hWnpp/lej1OWUrg5sMa987SR4fSEXnNhACe
 SHSzzp/eESmCAnkOtRjIEIq1GQ0QWy7qAd5/Wh4SfIhluD5TAInHr2n
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX6K7hWU4WS3ry
 7kk6G/oPQnSJN0+SvWF+OJbHgcuObdyYrhS+1uEfbg8hTzpHWXhX3xpOycGkm8+sfYCNQ8jG1yO
 /cbUKfc7bIFxyI5p6MLZBrHKF29niQM=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b214195 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=yqKxnA4B9vU82hv16OoA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: RgDEwFTJbEVTfBgojScwUgw_Ul5xR8e8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+B4oZlttWuZN
 GYkzqjFHbkHdy6HiIF21iJNoXuVkjcxs+rTs9UcquFDM1raFsN9/vcoalVOISuSjKUW0m3LM1Xe
 oI/JoL+3aXfab094yM5S+g33hZAyv1lQDz6LbLIOMHVi1ZqnyV3LbBkgEDuXZ/AOmbGz5gEDRkQ
 r/NJNYI+QrI44orlWONPepwWhXWPJYI4Pm2RRV1f+0nMt0cNppVMdQbRaDuoU3GTz8YCshIA17c
 JnMZEz9ccXzO2969jmEp9eiJaissmA/8waBRu9shKEIY+sX2JMcihcnaNSZwDnMij4nP1u8qa2n
 gcRYOjWpkBgRvWg6iz2S+7TvK02XugJ5otL8Z5xfyrpTwFb1st4xGlYX6gO9USklsc5o3CYkUZk
 zeNXuHo9GHFRJydweRwyoK0qsi9bJA==
X-Proofpoint-GUID: RgDEwFTJbEVTfBgojScwUgw_Ul5xR8e8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0 adultscore=0
 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053

An error reading gbx.lvl currently disables BX voting silently which can
lead to hard to root cause issues. So, skip BX voting only in case of
-ENODEV. Log and propagate all other errors.

Fixes: 020b8eaa1db8 ("drm/msm/a6xx: Add BX rail support to GMU dependency votes")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..868026558112 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1846,8 +1846,11 @@ static int a6xx_gmu_rpmh_dep_votes_init(struct device *dev, u32 *votes,
 	 * are needed as well.
 	 */
 	gbx = a6xx_gmu_rpmh_read_arc("gbx.lvl", &gbx_count);
-	if (IS_ERR(gbx)) {
+	if (gbx == ERR_PTR(-ENODEV)) {
 		gbx = NULL;
+	} else if (IS_ERR(gbx)) {
+		dev_err(dev, "Failed to read gbx.lvl: %pe\n", gbx);
+		return PTR_ERR(gbx);
 	} else {
 		gx = a6xx_gmu_rpmh_read_arc("gfx.lvl", &gx_count);
 		if (IS_ERR(gx))

-- 
2.55.0

