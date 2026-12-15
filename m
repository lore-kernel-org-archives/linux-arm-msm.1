Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322908;
	b=SnZMfNnL6mNMcnW2IG7xXolOq+g3Bdxa6EmPQBc9V78JkxyYjNsJGRgXaibaKFhY8x94
	 rmx/+Ss8MA9ScBGSTsN77MLbPk287VWPa6zYcyCvWKbcPU98eWhQuI3zd+kOBPViOhIBy
	 Lw+fFGb0Z6ZtbpIOsG0C7MniKZ23OFU1CBLDdF1QNfYowJ4uadoBfDEDFw1KYV5VmRrIL
	 SVD4FUkt8SWafyiNoWegYL/mcgWWfvKgzhmCcCBQaGjpP6s/douOfXLF4ZYVY8wc9H+kk
	 MQJH3Qap4eIZU5MIMwcMI/FF7bTwArbfdCPRyAnRqEHdIY/XoQXxcKMHardTfTUW83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
	b=YN/gd5Gysd3ZVm3GxsisWDrY6XorFZ7z8CLr1MzkBRNyIUVdi3CmSZrd+UUlCHn4/uOk
	 +4XcL7yDQVSk+SdlBL83GcjLpBV/F918DwCSUZ2I0N82eDFJbPsiIKRS+72i6PA5wETdT
	 p4tpA5ycTJbiowQ4+sgVMEBJ4R+Q6xcyRNxshRbXwwz8MrLCFCSXr3m5A3So5UCOWfVpj
	 WABqrDiXEHjrz7ZgBmz9H/iYa3f94NqESnPTqaD4wsFahG4ctjgID7gqPAF6Tv994xxwg
	 oovSNK+LyzCbdzbVoBcztsjSPHQOaoabAANa1n6XH+oFiWUKODYhhmY3A7R0DRKIBKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZHHSa/xH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jmu3Il47;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676F2606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676F2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHHSa/xH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jmu3Il47
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKfD2763124
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=; b=ZHHSa/xHu4oCzSeY
	rMb49K2//fuAjpqn40SwQBFlrXX3vOldf0v/HOj5k9uUeyCiU4G4wPwI5RgH+iiW
	g987gGvKfCXcLtisH47oPvEZWtMvXHqK48+GUMzW88oxy06uc0wE3W0kh9Pix9N1
	H8dqySiqNjuOdMpIyMjcnTX1lLZZc7K2sCAbpZclmhJiVewwbBb8NEVhgRrP2pPV
	xpjZPeinz3YunhCJUohpfHl/krOkm5NPPG3at2wqZ9JnGgg2TTS7xY9R6H812aMv
	tz/EDNQJIZuZBtH6/dgDN1SUbs6lg9TBN0pdQQ8eOrIKBk3U413YJsgZOVCkpL7I
	GSt0fQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa5er-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:47 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1261295c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322906; x=1797927706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
        b=Jmu3Il47/VT9v3xdm5xpsmVOfIShg4Yjxi4iBPZRpaybr7Pmd1/NWgaNqs8cnlPSAT
         UapiP3h85Lq53wGpksylwdOaDsz9q4Gi7xKVW51EaZfushQvCvbok/F3uotzeOPA/hm9
         5wNlaXTtBelF8uyGINI2N7MSOE6lzVCYDi7gBRHTqBgooZDVlHZHeUUmgszanK3bDVfk
         gfn663R1hZinrmUHZTZlR8owItL0OXGCpXnATO7gI5/0+l3V3MH6th3L26YTnbMluG0K
         kTdfdlnpsT+4C5E9R6xZTsAR6RqgE/piiyivhcvykpOJCB15H6d0Crqk7wJ5ZdjyRq0m
         e9Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322906; x=1797927706;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WfyOOfjErmPlwY8xjtQrA5aXQM5CHsHZ0QR7j1q/Zsc=;
        b=jsmVevwr3DJRLPmvYHMmzxxE9IpaVL2gy6XDcHFUnO+StUQIElx10bLSCmWvgTOUeL
         RweMvT0H/MSrCkAbz55xTwkKN3Fbqs4iMccRsXTPL3KRHkUCKL+TnwaMOIuv/joKrDgV
         j6T/csFqFCybbVo28mzsWDwiEl1+/ChZRGn5XfHXxdn4Z1FiuGRzYqN1w8N9Qkm5tUOl
         Y/XgaT9M6t4PKF93wUx7Q9M5NaC1S2DPBVAkdiFrCFC32/5JFKaWvDkOjfqP4DBasyRu
         BXLgiOLDMqeudrtfSr4yt+XtyyiXZnf+FfNLD7Z2QzHbT/agjLpitQxOQBawWqle5rrx
         PRiw==
X-Gm-Message-State: APuU4Z98OekiWwPqPPebnmNWFGDv1tn0bRnJk5uQou1KC/2exdi+09Dp
	grtAN1iR/7JjsBK4qTkms0VABxWFQzhWY7mXe30KJbLrsvrT5FDmcYUq3/WgGQgG62/wqZ9udB8
	e9Uj2Mf6x1Hn16CKfW/72lkyOjoxTBeL2k8UT01tgXD4sHm2n+ObWYraJvPIumiQNDaPI
X-Gm-Gg: AZFdTZfxKhshQp330vhuV+aQsfAefusP7DUpo455lQteIfEUpeAUAgBGCvYBZMUGSqu
	e0KFsYkqQDNwgUFiZ6ggMir+SoRvFgocmhwHZX/PBS7Qy5AA4TF2iZVyRs2B02fLp55pjGPYUAL
	AX+mzdQpmHzfI9tgtbSt0usvAL76VX3/Nh1ZXFsG5KhLaHXjumfeuQdp+Cu8WMehghv3ejSorKC
	B6lE604btE+8cF6sVSJxVbPCTcS16SOwBJpsaVUqcqMjVr9Htu0RtjfOczhO5DYzEMD3e1sZWkn
	4auMDg+YRAW0h1EETVG5LcJuJLiiJRaW1lbHVK/N/IKzKvqGrIWlKkuyelbuInC51lh83tf5XsG
	IrABJp8BN49m4ZlxkbGRc9f3w8q6Axnj5tqTZEmOHOEqTRSkChhwBdJ/R3iGFKSbVBbJq39J3ZR
	lNzEyMw915T2h0HX/36EMpghkkvQCGKXCEinvg
X-Received: by 2002:a05:7022:b15a:20b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b6250e598amr6747740c88.4.1797322906029;
        Tue, 15 Dec 2026 00:21:46 -0800 (PST)
X-Received: by 2002:a05:7022:b15a:20b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b6250e598amr6747706c88.4.1797322905387;
        Tue, 15 Dec 2026 00:21:45 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:45 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on destroy
Date: Tue, 15 Dec 2026 16:19:15 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX2a/MllQhCK82
 74VtYaEUccI1WIL2rzLBtMkxzmTEObmi/36Pda7Nwlg84cDcek9HZZYEAYpLYmwnnREAQSRYtze
 anO4mBG6Bd6UnENX120amBnSmAJ4ixU=
X-Proofpoint-GUID: b8M4NtNo0TbvBpkwiL2rNcr1m_zEt5dy
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20f89b cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qeuA7zY_gEtwO72On4sA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: b8M4NtNo0TbvBpkwiL2rNcr1m_zEt5dy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX9ugvaYkm2ZMu
 BVvrFqHZQLZcisyo/Ul/4PYUCOL9nga08g0pkc8g9J+UBHUh/Jenr5NLhjUKtFVwzfHUYUpjv8o
 i5q/mHzqEGe5s1dz7sbHFmV6Wy2D0jybPb5V5MIKLhIZol9OmLH5TE3kaLBcK/fUj9ESPHqjteU
 t5mvmWthQO6wVuaAiOq77RdW4OhFKuJ7ookROQg7VVh9wgkRSnSYaduFNKrWQe/Gc97n78eIE8O
 3+9l9NakOCZ9EE/TrKUTiaHNDRjEnG285GefstIxvQuPvl6Fe9ysJF+6v+eaAoRJQo0wc/jh188
 RTSJhsdRMIU7goyZVXm9YUfRNMk7uGiGGwEvXQTHIe4nKyq5rs2+rk/9Nf1EQNUktD9ltg1Wtsa
 EwBmE9ukQYeR8mvXZyOs1L8bAUj5n7uqlR8LKYj1Xd7Etap/ZNvdmY3NpP4xvdifoALdF0bM9qc
 U5VSJNgzr2AzedzR0gw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
while the icache/dcache/dummy buffers of the new instance are empty, so
the first GPU open after a rebind fails:

  *ERROR* GMU firmware initialization timed out
  *ERROR* Couldn't power up the GPU: -110

Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
instance starts with a cold boot like after power-on.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..90d4bd72f9ad 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 
 	mutex_unlock(&gmu->lock);
 
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
+		int ret = pm_runtime_resume_and_get(gmu->dev);
+
+		if (!ret) {
+			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
+			if (!ret) {
+				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
+				clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
+			}
+			pm_runtime_put_sync(gmu->dev);
+		}
+
+		if (ret)
+			dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
+	}
+
 	pm_runtime_force_suspend(gmu->dev);
 
 	/*

-- 
2.43.0
