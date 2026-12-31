Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693036;
	b=ZatXa6knYpe1FWxouhMmV6aNCZgfYXqgf/a9DRW7mp3Tu4VUdEAotZAu6ImN5ynMqBVQ
	 hSNDiSsVAVdjmPs4vIZMkP0GZCFjeDmF5qfr17M7psvvf8Rd7vvyH6qehiXL3XLyZjIrG
	 2CVLA5JgPTgPthdOZnS2ZPFuaZgi/dm26i0Gf4iVWPRI2PgyOC+E1Wa8BCzLz71vFo24L
	 aC6UPxh67xIihbG1x7V8gy7RQvp5c1mirPIb4vXgDC6uaBeZJEV8UszCvU2Ag3WTitGdM
	 tzCFoTChbfHxaDg85cT6aj3PeK3wLi20KWMcSofRO/Pj2ElqWbvfJcSClbuFX78QCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=;
	b=yQjXYdpnr4N/+/9It/RmcOb4CF95OpMACTRgQvSxrpS3Io/Edfyk4sw0acNrWNXSOO6d
	 bZqcOGjNWgJbH6446TR3GitN4z8QHw6GCNKBI23SMakGbfq5nzwAGNiwdz+3+QT/7LOdh
	 fg4lyeurHOPcZeAE/f8vHnl83sh7ccseYeTC/mROiUrt7MnONbVaGs65jh5+ONe4LQIO0
	 txXzl7a4TowDOFYzS7b2EdmB7woDVJ8X09sD1/z+QqoPqB5H2qOTUK4CzagftPNdozeg4
	 y02uWj+YuMdE4CA/ImU0vhz3OOV+F15cAJO8boV0O3GtzDG3T621SJqyCgwUqeouVWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M5cGV6To;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/iGd7qF";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770B4606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M5cGV6To;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/iGd7qF
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26WiR1775412
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=; b=M5cGV6To2aknmiHR
	lXlSKXRj/6XoiWqOKwXsIKRxtGcypO5IXhpoicohswzVEI7++aQH+P9blJftX6Fi
	RmROr4CGVEmCxhHAHtWJUqcYyruCYVkwnmdz9QbILnDT9TvMS/ZiaNLJImYaR30Y
	yBQjT4PhOaEDTHyHvqkT8fb85lVBfQva2JT47ajMj8HeY9T4YNifM80NZ9sXkr/6
	mi/sUt4LmxmBPcigBhY++CF66g52mdcNx+IcYm1aSt9hrsW/P7j1Cz5jpzyOuyxt
	Do4CRMFrCq/oSlmJ3L45j3i5+K52XORBfHyFR6JBY7hdSOpZ18es/590cT66lfA/
	ogDbiQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6sv4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:15 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so4483820a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693035; x=1799297835; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=;
        b=E/iGd7qFS6osEqJV8/C+1AgVKfxWs2oJcSCzjcagHqXpwoa29H8gpEqNiyy9P5fOMe
         BQgre04JyRApbvbI3OhfSfTFKZLnvfFv4ClVcWEX2tggATAhfXkpbhO5g19c6JPDDpDc
         9iVW/OvuAw0Uhdnug3oBzYRYfdoRCq2k/Ic9CK8PuhP17A70mi3sNrc2PH8cniPkVBBc
         8ZHiq8+pC/cK11Chhv3cH5Ly6D4Utcbq/AD4LLzje9iiMvYKu3y8ZROh1DYP64GShaVv
         FMY56zqiCRa7dNzXtK7bS+Am5+joXrCT7xFm1pg4/hdPVTWZ2Xd4XQaaGcipNq1LduO+
         IVug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693035; x=1799297835;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s7zEVrD9+EKo2PUNYvqv977aGUOnB1GbZq64OCubLyw=;
        b=sE2u7KWtL1kuJHSOHcm61CJqpc5OiwTSFtnhsONS4j3lxHTH1eGgo9d/K8CENvXqz2
         SU8ZV7aIm3ykZbxXT2efhF4xZnKS4dkjXnS1xaUTVcSFIgDGkHydZ5svFX8GnD9W56g6
         yRLU3poQWwyg91hBXcw0jzyjb3JNMJXvVFrg+WSts/YixOnJclpQR0eqCi1gGRcaF70y
         +iRVQflOciFWR+3ND4pfQkkHIvgGTt0etdbHtC9k4X2z0i0WV1I8YKvsA47gvB/IPhbs
         zsdgZfYMXa07uNfonZxH53Xw4zUzjqUpz3v0nZk80PF1ZWIy0usgClrqLfX6NKtvVWxF
         8v0w==
X-Gm-Message-State: AB4q+uEZFc7TJvWA1biKlEHgRWeYoe65in6cyukSJrvubbqJWRnITzV1
	Bya47d66s9UyOtGuUetNbpal4hnv6DN3xOhC2xRXxStz5KIDAe+SXzjtXSBj5NisihfHsWu2Vzr
	h4GmH/HR94tHMKIO54CC2vLwXWKjLtph3yyvjaSN7byuRmxbuLVVWfFvcBK9paGZ5sEQe
X-Gm-Gg: AZFdTZcQ/mboW3cj8i/o4SnHeqQBe3fTH+Lcja1Ty2ozsReQcTZBdDzsz5r8kYgnAxY
	Yf1cM/sUPVlC5koTElBmtOfE4nKLglH+5duZ6Oe1yjg+UJOS6wXoda9lBVhcsxCuFUztuD1NVrJ
	Gg7MXfpzpgXBc318puNRZU29YclH1rcVYIcBoZq0CdsXZYQH5BpR4ofq0WEkbs2NTY6zdks8b85
	Oe4MOvK7osRVC8vnp6mrcDt5h5f6WlHDAqHRG7uEKPSEAchD8RIsqy9cYlwMMGNapLEYdp1xki1
	9OTHRarB2hOm6jc2zo0jiYrWkXUlsjQgS/DIuSsQOANvTILRvnh1ut6gWpEQmdtGnBE80Q9aa4p
	KBw49Yn5U5/xQsaPgJ2U+S/neFphWPSJ1kZvg4x11F4Z4s8416STtc3tpCycVRfeZFmdV4ntBYl
	JLD+RnIZdl
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id 98e67ed59e1d1-3bc0a2cc9ecmr10297178a91.33.1798693034723;
        Wed, 30 Dec 2026 20:57:14 -0800 (PST)
X-Received: by 2002:a17:90a:d888:b0:3bc:a2c:c84b with SMTP id 98e67ed59e1d1-3bc0a2cc9ecmr10297153a91.33.1798693034082;
        Wed, 30 Dec 2026 20:57:14 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:13 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:27 +0530
Subject: [PATCH 05/10] drm/msm/adreno: Add support for Adreno a735 GPU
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
Message-Id: <20261231-nord-gpu-2-v1-5-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=6893;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=mLupEuS30m/lx+DVZ307Vw0a0cR7VVDX9hkdQFVm+bY=;
 b=3ogxoe6JLWrdhq3oqoQdbm1h7CwsyhtGFjKNoan2eGvxznYYV2XRwUtcvv0o7nkk4xOanHIhV
 4QJEiaUHxPDBMFno0JUQhpxYuRnba3p17k/ml7yOQ56PaaaSb4kddby
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-ORIG-GUID: 3xJo6rnnUDH8Kjyw03z0FyDQIdktG-tM
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b35e0ab cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=G54rx27M4XMEpvx3P_kA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX84Lrc6ecYUJk
 DRGQJ2CcNmg3RsUWeoIBoeorBVDtq150A6QgdGIxo3aBKI16TdrN56CbsvEjmbRewrO8ZsN/YGb
 uAM5QSGVm3iji2b8csUv/YiyU+LjVHk=
X-Proofpoint-GUID: 3xJo6rnnUDH8Kjyw03z0FyDQIdktG-tM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX4t32AI6UsjKC
 fx7pWupD1nllCKEsk0Ut807SaafhfWfCv7i1Jp+DziSA7+AoOfsqGFGxYm/OGfdpv8+lmAAXuJh
 Cu8GH5Erj8SDrTvmtkZkcmkYDocRT69ie/O31elhm4j3EXg/e7LQDkbAasKlhF8KP1ztqGO4U0V
 rcWHqV6kJ7r9eFG/TV2cD5i/7T+mJAjZ1cakztLhrrggoN2TlLiGBFiiDd7II7qFEysIuxks/If
 i02rq7vL5dzp3zztEtrfyJKY6FLlYUpR3N76yGacoXKn0FlYwGowVPxi/MltanNNgiRr51K0NHR
 18GE7eJmarxE2hrphZdCanWc//n6dZiR6Z/TvCau8Jf9wPsdLYJsh33JaohoZkFCP6qYGLWqiFo
 O0rS9ydohRjFFw6CRDOxL3uLxxI+dNf547o0GqZfThYhfhHXPkC0RUp2VLc+DygVeggjC+XNdIV
 ixAfEuly+pRK0CVmCOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Adreno 735 is the second GPU in the Qualcomm Nord SoC and belongs to the
A7xx Gen2 family. It shares the protected registers, pwrup and IFPC
register lists, GBIF CX registers and bus BCMs with the existing A7xx
GPUs. The differences visible to the KMD are the chip id (0x43030e01),
the GMU chip id (0x7100000), the gen71600 firmware, 1.5 MB of GMEM and
its own HWCG list.

Unlike the first GPU, a753, it is the secondary GPU, so it uses the
secondary zap shader PAS ID and the "gfx1.lvl" Gx rail.

Add a catalog entry and an adreno_is_a735() helper for it.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c     |  4 +-
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c | 95 +++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/adreno/adreno_gpu.h   |  5 ++
 3 files changed, 103 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index d62f900d61a1..19494bba7d91 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1048,7 +1048,9 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	for (int i = 0; (gbif_cx && gbif_cx[i].offset); i++)
 		gpu_write(gpu, gbif_cx[i].offset, gbif_cx[i].value);
 
-	if (adreno_is_a8xx(adreno_gpu) || adreno_is_a753(adreno_gpu)) {
+	if (adreno_is_a735(adreno_gpu) ||
+	    adreno_is_a753(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
 		gpu_write(gpu, REG_A6XX_GBIF_CX_CONFIG, 0x20023000);
 		gmu_write(gmu, REG_A6XX_GMU_MRC_GBIF_QOS_CTRL, 0x33);
 	} else if (adreno_is_a722(adreno_gpu))
diff --git a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
index 9465ffa3dd12..87cf60c40f52 100644
--- a/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
+++ b/drivers/gpu/drm/msm/adreno/a7xx_catalog.c
@@ -134,6 +134,64 @@ static const struct adreno_reglist a740_hwcg[] = {
 	{},
 };
 
+static const struct adreno_reglist a735_hwcg[] = {
+	{ REG_A6XX_RBBM_CLOCK_CNTL_SP0, 0x02222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_SP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_SP0, 0x003cf3cf },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_SP0, 0x00000080 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_TP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_TP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL3_TP0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL4_TP0, 0x00222222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_TP0, 0x77777777 },
+	{ REG_A6XX_RBBM_CLOCK_HYST2_TP0, 0x77777777 },
+	{ REG_A6XX_RBBM_CLOCK_HYST3_TP0, 0x77777777 },
+	{ REG_A6XX_RBBM_CLOCK_HYST4_TP0, 0x00077777 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_TP0, 0x11111111 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY2_TP0, 0x11111111 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY3_TP0, 0x11111111 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY4_TP0, 0x00011111 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_UCHE, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_UCHE, 0x00222222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_UCHE, 0x00000444 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_UCHE, 0x00000222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_RB0, 0x22222222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_RB0, 0x01002222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_CCU0, 0x00002220 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_RB_CCU0, 0x44000f00 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_RAC, 0x25222022 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL2_RAC, 0x00555555 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_RAC, 0x00000011 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_RAC, 0x00440044 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_TSE_RAS_RBBM, 0x04222222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE2_GRAS, 0x00000222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_GRAS, 0x00222222 },
+	{ REG_A6XX_RBBM_CLOCK_MODE_GPC, 0x02222223 },
+	{ REG_A6XX_RBBM_CLOCK_MODE_VFD, 0x00222222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_GPC, 0x00222222 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_VFD, 0x00002222 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_TSE_RAS_RBBM, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_GPC, 0x04104004 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_VFD, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_TSE_RAS_RBBM, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_GPC, 0x00000200 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_VFD, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_MODE_HLSQ, 0x00002222 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_HLSQ, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_HLSQ, 0x00000000 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_BV_LRZ, 0x55555552 },
+	{ REG_A7XX_RBBM_CLOCK_HYST2_VFD, 0x00000000 },
+	{ REG_A7XX_RBBM_CLOCK_MODE_CP, 0x00000222 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL, 0x8aa8aa82 },
+	{ REG_A6XX_RBBM_ISDB_CNT, 0x00000182 },
+	{ REG_A6XX_RBBM_RAC_THRESHOLD_CNT, 0x00000000 },
+	{ REG_A6XX_RBBM_SP_HYST_CNT, 0x00000000 },
+	{ REG_A6XX_RBBM_CLOCK_CNTL_GMU_GX, 0x00000222 },
+	{ REG_A6XX_RBBM_CLOCK_DELAY_GMU_GX, 0x00000111 },
+	{ REG_A6XX_RBBM_CLOCK_HYST_GMU_GX, 0x00000555 },
+	{},
+};
+
 static const u32 a730_protect_regs[] = {
 	A6XX_PROTECT_RDONLY(0x00000, 0x04ff),
 	A6XX_PROTECT_RDONLY(0x0050b, 0x0058),
@@ -486,6 +544,43 @@ static const struct adreno_info a7xx_gpus[] = {
 			},
 		},
 		.preempt_record_size = 3572 * SZ_1K,
+	}, {
+		.chip_ids = ADRENO_CHIP_IDS(0x43030e01), /* "C314v1" */
+		.family = ADRENO_7XX_GEN2,
+		.fw = {
+			[ADRENO_FW_SQE] = "gen71600_sqe.fw",
+			[ADRENO_FW_GMU] = "gen71600_gmu.bin",
+		},
+		.gmem = SZ_1M + SZ_512K,
+		.inactive_period = DRM_MSM_INACTIVE_PERIOD,
+		.quirks = ADRENO_QUIRK_HAS_CACHED_COHERENT |
+			  ADRENO_QUIRK_HAS_HW_APRIV |
+			  ADRENO_QUIRK_PREEMPTION |
+			  ADRENO_QUIRK_IFPC |
+			  ADRENO_QUIRK_SECONDARY_GPU,
+		.funcs = &a7xx_gpu_funcs,
+		.a6xx = &(const struct a6xx_info) {
+			.hwcg = a735_hwcg,
+			.protect = &a730_protect,
+			.pwrup_reglist = &a7xx_pwrup_reglist,
+			.dyn_pwrup_reglist = &a7xx_dyn_pwrup_reglist,
+			.ifpc_reglist = &a750_ifpc_reglist,
+			.gbif_cx = a640_gbif,
+			.gmu_chipid = 0x7100000,
+			.gmu_cgc_mode = 0x00020222,
+			.bcms = (const struct a6xx_bcm[]) {
+				{ .name = "SH0", .buswidth = 16 },
+				{ .name = "MC0", .buswidth = 4 },
+				{
+					.name = "ACV",
+					.fixed = true,
+					.perfmode = BIT(3),
+					.perfmode_bw = 16500000,
+				},
+				{ /* sentinel */ },
+			},
+		},
+		.preempt_record_size = 4192 * SZ_1K,
 	}, {
 		.chip_ids = ADRENO_CHIP_IDS(0x43030c00),
 		.family = ADRENO_7XX_GEN2,
diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index a83ad505ebc8..75e453a46104 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -570,6 +570,11 @@ static inline int adreno_is_a753(struct adreno_gpu *gpu)
 	return gpu->info->chip_ids[0] == 0x43051701;
 }
 
+static inline int adreno_is_a735(struct adreno_gpu *gpu)
+{
+	return gpu->info->chip_ids[0] == 0x43030e01;
+}
+
 static inline int adreno_is_x185(struct adreno_gpu *gpu)
 {
 	return gpu->info->chip_ids[0] == 0x43050c01;

-- 
2.55.0

