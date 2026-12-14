Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245179;
	b=0NTUptoL3OhBIU4qaZdRjws38FkCQs2vxwLHYN08jtr2n6olUfOe1Ukz8dfEWFjzuaNC
	 xMalzkGKzG3PBI4N6wRsGZ78iNUQ3hraeFDRh+Et9ICi2vSTgbI0XTZT2JTp0tq3tlwdB
	 6/zqbvgi40i3ClyC/HIkhWGiH3v52ll0xbSZn29dDPRx5wtv7WL69VjDRy5cAEVpMn0rk
	 dmlAPF1saIWNk+7k6T6N9/qWXQv3pfcsuS4eN+XApDNf6ohq2zB/IgXIZBSGpDumnbVkg
	 7kA7RIZBmHW8w9QTvX1NKFzVJpuKwIWV7A2ekOOQ67HTCRiV/b5UC10iQ3IJrGjn3+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
	b=VOTh9AVXz6toKPyuUF4Zu6Rbnakh/MQ+WIgC2cLk8KaAMWkbjUY18achuR3Qoh5CBjrf
	 U6yJpEHfurPET5hwNDBrIsYVQme9yEMC3UhOmGkwLA3drraqtqCerDMpqZHacsq9ZyFAQ
	 Fy1j3C2Vdv7Gj7RoU9b8dNiBSc6SJqYw2Bvt5DekLa3BrvZMfUpD1hqklGym3Sg1i8M0C
	 xx7ywH1+mT9f1IweH36kFEVVky4hFmP8lSH5id9cYMxH2IVwiBs3/Lh6dggZpJZ4uBNc1
	 hbdUpTOMpQZxFQpkpI8Wg7zBybDJTKqTBnrHX0u7vSBzojeo8BqAzYQETyHGR+mvCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOCZbOrX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC19760A2636
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC19760A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CplfY+Ae;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOCZbOrX
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh6sl1918461
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=; b=CplfY+Aeb6NiTyCf
	7FnWupYtupCapJu+vWq91/WmIbPliPwOUSqiUcnlJyLj86E6EzNUgb9BAEUS2CQF
	5r0BivVeHPspEDrI9Ewda10fyYs44lWAw+Djh2qUEMeQH0TfmOfWP2WVgpq2H4YU
	HeOTbzchpfc2Xg3C288PEBZ47OpEMyjBQ/6Wdd77ixZ4FJWrFLlRzZe3knSZZM0r
	YBiuCZIRFUBG/bk2FU2s1llgzJ7OPjn1MuqquyXjXpTzjIzRIV9CPPL1hJhvbbNT
	JW0otS2YAU/QJS+afCGtYeh3cvUiFq6xf6mhh1N0orgIJOE0ZpIXC4wM8Dq4bML8
	NLYL1Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0kf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:46:16 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso3010047a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245176; x=1797849976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=dOCZbOrXomxdMm2+xDi+HKr+HJin1reTmd/uePFOCNo4i2M8nO3el4Mp9QkmEBZXFq
         /mbWw1QUnJpAwPo7zJ2ljY9WJmYdpdb27kFOdZa65BMb2dDolU1mi0TWSDaiVAJHcZOB
         KFiYXw730dXXCnx3DE/v2rwaIYxy5osvELD+LB1EL9gXkvUvAEUXAElrnz7jMrq47ofS
         NVe/GEriGmSgX37f2vrzax8Q8o+VC6eBhaM90+zIGSWURfuhP4u15oGLykDxrrzkr2cX
         R9W4eDWhrmh0p7SgBkKRvsAud2h6uVGADuiM3lVKrUyyaSpHpc/juXAdm535piZqYwL/
         plgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245176; x=1797849976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQ/EiMC/EDAiVeoAkSB96/dSdJzn0ye8yC4TubPFqsU=;
        b=QNCWjnPg+HybLF/zN7Lf4mDpbX2Qd/CanDN8qqZsti+fbwoaXHaszab/p++joVkRkO
         1XJbK4Zdx+QYH6rAlsQUazfhi3wFC2I0xxVmaslYe7VcGmyCrO7LJJqX+Sv/cSTbMjbs
         xXYBtR9oMwD8rK4zyNmtF0ypNGtb72DFGySrvr3nuMxXoSbm7J/OoLyrkBKswF0oZkIE
         sF7OViH7MYMi+cXFqa5uOLoLLirtQeZr0CxHqK1XDml4ScMhFyDqLTwYE0/eCVAZ9czd
         Vrg0oruPQEC6lM5oWG8w2EaaZsk1Clxk3E+SXFMxyIt4aCXfsuDVqk+JMuhBBrALSPyj
         RtEg==
X-Forwarded-Encrypted: i=1; AL+hErFCVTSvqypjiaCJ6r665WVu/Xy+VllvEX/Q1rEzFSRLfaOjPnUp4TGQeK66YGlNTRj0tgtnB11B3SUOSJeU@vger.kernel.org
X-Gm-Message-State: AB4q+uEdBWHpYoS79JBTkLhpH44m2YpOvy4oL3v/iUp6bnbXB9UNz5Rv
	WqGMKrNPZUJkQfM6DKztLij88rYL+iSaFMjFlMDv7fpWapKVhCp5ZLmG+d+dzassTvHy8miCmdQ
	9xkdFikCd4taksRSltooSCyRl0lhU7ZFJEWE2ylhbALggN6VUgx30jI8OD8U7lZqs5lsp
X-Gm-Gg: AZFdTZfLr635QuUJMqh/IYdmI2TCUtulG+njNyJ9qVgrHPdUSozozQP1z7r38HDxNIc
	XYudQxpS50ALc0f4haUHs5vUOxQ2DpdOpYYKYcAPCL8Z5747/seI/H0UAHz0F6jb+FT6IKO+Dd0
	2fUuXuflHwy0ykdYm8HkqwDl50faPRcde+Ln0toIXzSdX5LJGkqPoHt7YkkRLM9Mhm+GK2pQqEX
	0jPlWOrNEnLiB6wZePChr7kgwrr+2eGpw7G0gIrYewHYhcLXWxvaUDLr/RB/BFPtfuUEEwKd1fW
	Bf2HFAdaLNZtXIeOE28UBxldQOmikr9VgaYzt0m9aMRKZzC47Ru4UxfZny0a6lldYIFkVthsicH
	8qWfHCQQqrHHOOEllueuaBAQ2pKsSU3dSKEAP/mHy1tWL5GbwJMM7PJjW7XFBNliqJ0ku4HASap
	Ym8wvBf63oSEnhRego0WgCK4Gz6E8qBUUBlqvcul/ZCzAjeGXOOg==
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945286637.56.1797245176170;
        Mon, 14 Dec 2026 02:46:16 -0800 (PST)
X-Received: by 2002:a05:6300:8b0f:b0:41e:880c:5148 with SMTP id adf61e73a8af0-42341d1d01amr4945261637.56.1797245175588;
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:15 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:31 +0800
Subject: [PATCH v25 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-5-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=92wtjCsZdG5gNs/9XmoXP9YUor3OE/tpzc4V04CPpac=;
 b=Cya5AkTsjjzX4toDMPISvxe5T7BUYi4ar8k1+pteV29pCjCMyzALw9O2dQxpCEdPqzQB0g5aX
 387dKitYXibDB+7QUXTXGNgjhFHhr9enimbww2GKhH4Kk/F2v3M79/U
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: 4nU7gEIoEAds84wLhqxPF58ye2VdCOdZ
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fc8f8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: 4nU7gEIoEAds84wLhqxPF58ye2VdCOdZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX30zeDYl4w+00
 2UBUWxvMYVQ1LA2klagyJhAtEx/t23sE6QmhGH4Ou9o9V11n34nTb+FsyJMvFvavrlz7Ixhs/Kx
 ykPUxrkWoBMQLFxg4mkQ7MaL84aWgDiIjuRlNI1BsNE9+thsdR9jnFOyoET+c4HKZz1s0BvX5Ff
 Q5y33lt+v8PQiSb+03ynLFiaUHRxFLLV8sTbMVAWa11ElzA9l/w6eKH9LSFmWbg5WJqwwZAZHU4
 EvyT4rTHE7qHUcYxvYpJZTK1VnUfGytH0vuKvsJA3HhH0XMhpNf4wjiq0i8Md3THY7ggQkPA4i7
 cKZ/lqgAlywHbBtMynsPu89OzOnw+OdYUbJbHewGMVsds7rrqnQYlHXQTU2ZwZMOYYFZoDhRZJC
 GRq9W3cko4Qx3luaoqbVacJHjGBmBrow+bXWOazn2EpIYR4v1WlHIlSUrirQLhYiGJ0PVvlPa07
 ihItsG+THnw/E3Qrx1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX7MSmJEf4Pxpz
 hIywl+uCJej8zjMEpEiAE3TJ2hxZACdSgu2QZ7zO+QuTlFQtVWc2y7clcO/43/3fbCVr/yjZ0P+
 NnPP4wP49v+QBJQnWot9l7nvr/1ewrc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 774f02898545..0e9870906386 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

