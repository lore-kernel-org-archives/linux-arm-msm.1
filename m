Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533298;
	b=w0LynUUpl218foW7mgdj1X0ipfrvUcqpe2zt9vMddxf3v5DGK+EdIr0hljJMupsZH/Xf
	 MVB/RsnTF2UmCFI4UIHKPPm23D3JqMWim2EJjFusoF42npA5Uvz07QIk9ZNSMnoQietNw
	 IupVr77BCpwUp35GvxZhuKvk0hjKjCnw6Q//s9+GY5XFckx4S1qdYRRy3bOUqI9i0brFy
	 0cf5zYE0N2vNfW+T6pchbC3X91UKfqrofw6SKHyKQ6A/0qP+qptTfTWVBoa/Q9G5S6EIx
	 TqPd+JYqJ3ZZSsO8SNnPcTX9ho3ntED0bH9N6J+uX/n3vYCeAOsPdOHQZzBakC4WPqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yAnEGoIn7IJ74YFeAKullCwPkPVthTpc4g0Af9ic0oU=;
	b=ncPDMTbPjCWPW+b3eUIPXvOW3PVTV3ToaaqZ6Pu8OHuErx52h+q3vDLuAcoqzBNz5ey0
	 HXvQA5vpt94fzc3Fb91So0N4izE/0GPR+AFwLkcKieiLbu3AWTwOHiYXBJYSGlWuGWI6e
	 5+n25+aqXq+4uP/0VCiRZlCIc20opMRH1rD3iA6PSjtkM8S2eZdZ+ocKZZfdi5oa1GiRu
	 0lBsBKJT+TQHcVRkQx5/rj7J6AZncd2vbN3RTQ+fnNDPfiHgGcEdFs7NmcMsJxXrA3IGx
	 UU5f8DfyhMM1gjW4a0cz5PtAinPjL9TNvsLyKpj41Lnl8LMXg7UBzFGTfweKk61UWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW4A2ur5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwN7XbIn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC1B606A6B9
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC1B606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW4A2ur5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwN7XbIn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8meV1169716
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yAnEGoIn7IJ
	74YFeAKullCwPkPVthTpc4g0Af9ic0oU=; b=QW4A2ur5q3FAvpyIsCoVjYFZbyX
	TuNvh0tw/t11SD/vqcerqc8TdnblCF930i2nIBHyRidaoe3KXwJiA1a8opWr/cfH
	a2mM0C8W7j5Y6kotjBody8E2gPwXMW3er12WjofBOVGJ5TdRf2Ah7TRO3MMi5m9F
	nKQtDQgEt9u6fuW4zOF+tFCptbvFVHYiUH64kcy1u0iP1UFLJQl268aPvM0saIbc
	OntF3pHTyrlAfYZ09685Hb3HOB5Xf7Bu1x5qfm4mlGOWXr4Nymi3tcUlwPFU9WSn
	xWEbnd7s0CEuIoxHLvNYn9XrzOJNv8fHJ+vpUprZyYX/sfzI/sRscr8j+fQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunt1em-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:48:16 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f55dc6138cso4069435ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533296; x=1798138096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yAnEGoIn7IJ74YFeAKullCwPkPVthTpc4g0Af9ic0oU=;
        b=QwN7XbIn2ItvHZTLeunwUY9XllgO0bPUE3FvKklEzY4ycRsJzpllKpA8UPD2o/Fe6F
         zsFdXAOQ6LRWJvj60CkkAk0nrwLlJPAstZEEwXvd0Px8YezCa3KUZEX6cFLQtNMfn/Vp
         whG+7BlsB1Ke08dsflD51GfRzO40MvG48whwLxNzFGtpbVPw34x0leb5izCZ0GXLQvJV
         8N16gTRQktzWMR3b+m081vdpO5z9wGi2ZTugz2SFX6BsIrsnR1NQSEUAx88atKROlXwW
         a4yfsL5rHkEXQVqjUM79jTMgsyz2l4KQ0BvwFOa3u57+aPgA7I9MWkY9bWRuCxCzFzrR
         yqog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533296; x=1798138096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yAnEGoIn7IJ74YFeAKullCwPkPVthTpc4g0Af9ic0oU=;
        b=wneOg/yjBu68cu3ZrssUvYtMLm7c0lKVKSL9fQyLUIOO0cbr2WQqW3UURhK7v8xR9i
         FVSksnHmBthgPkyMve6QS6452LtosM0RE/34/keHDm54eUXrT8bBPjAKp1fR3GFQWN3d
         i3GokQjTnrW+05OZT7F4NyaeqPCJze/Iji0+kPMLJbu6zyGcUMjHCZVVpfS1N/BxFXy0
         gPPvGH394DVzFaQrDkronpfw0GvFmQAlj3Q7KCGg81TcHUaez3+M/Px4tVfIoa2WOeec
         iocm3Zy2IZxX+NM9okrcj7cWLE5t+5rwm39wUT5xxFHGq4SfAMThGzvQXWCVwU4QgoZB
         Xe7Q==
X-Forwarded-Encrypted: i=1; AL+hErFXiiFB8tZCjAj3YCTSj9EkMK7gM2/ZsATCUMHkfMauD2YDqqhW4h7FVLp7SqlZkreoomFyHYjhUIP/bDGc@vger.kernel.org
X-Gm-Message-State: AB4q+uGdv3yD3QskJcOG2jtw/qOn8k28Ch27ydDW2gQl0/yY2kuyM3yd
	/pGSR2YZ7CXcz2hjNZQxH3FOyBnSQ4JsBK4PBZohBtNAfIpyONPvGzqW6LL6scy6OCLzA163T+o
	tZyGQAE5kpYD0CsjBAIOuPJfKLte0aHydxunyQg6RV8STJRmmrWEA8YFt9XuL680Ni3NX
X-Gm-Gg: AZFdTZfk0LxTlXQAPxNm13geo32yidzBftjUsTSo99psmTEdzjjS687fwVMjTnJDhRV
	Jf0EbCKGiOQn3+KqkEMVQJP39Q9Aw8cmP8ioG3Cqmsh+wKQKwt1g/VYpdxgduUiXW2Z/wYFESfu
	9PIrO7KnaD6TNhSVzytLuGi8aL9wIHVYytDu4j3NZJ9Xm9ABR35ZbUFunNK0tnbfiXtXOzzUqOl
	w8Tb0DO130BOHCRkTeCDzPi+Vp9qXb6pQVy0deq8+W7YR3KEJl2pccj0jSdYV0fo1KG3tGJFJwB
	QLkb0AnV3QwFChpaFbKjAoX8aVlm3tL4lQf8T9Pxs7tIxWOhpwlCeOAnaVVYk4a7OAQE2g9dJNh
	oDOqPwK9pywKQkeSK0b7VFlDgJvX1FDKwnEymSDlydiS+BhTylXmIr+TkJH/O6f+IS81yVr9xAD
	N0R00tMeaIv56o
X-Received: by 2002:a17:903:2308:b0:2ef:d243:6580 with SMTP id d9443c01a7336-2f548b58884mr18737875ad.15.1797533295881;
        Thu, 17 Dec 2026 10:48:15 -0800 (PST)
X-Received: by 2002:a17:903:2308:b0:2ef:d243:6580 with SMTP id d9443c01a7336-2f548b58884mr18737765ad.15.1797533295344;
        Thu, 17 Dec 2026 10:48:15 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:48:15 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 12/36] media: qcom: av1e: Dump the VCPU and VCORE state on boot failure
Date: Fri, 18 Dec 2026 00:16:00 +0530
Message-ID: <20261217184700.2460913-13-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfXyqPrROOlTC1N
 TMqUvv/7EJMjsA2JR435XgbDPBlPZiv+O3mYn2xD8Q1DUT3l2hSjYiRpV8KFu06MhUSqVuzugOJ
 CSOFPcPNCdhnpXr7DDiJ5ynMje6BcfA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX4kKwcB/SqCf0
 eKM/Tl7IJ4mB83Cwku2tFLMmwsaInL5geQzf5ziagcAujOTZ4Z0z0cU9KESu6BU2nQ54WCDK3dj
 utxx2fNU1am4diTFaxkEiurGBwNjvYmH0PcuXuIzQMmvE6IQa6xoGBjYjBbJQn5B8OK6326K0j+
 uh3cmoEF0s9YlZT5dJEqTRrbnhX4rhahO2wsVrdGFfwDk0jEdL5LAZacWiB0pB1NT1UODMW+XOt
 vBPNYNZQ8HCxR+c81U5bonRTC0+2pUAoPCBriYruqGPMAGXWGBiijizzuX9+EoN5se450DXbak/
 0QObanWM8aphxTwgtWGbZtff8QscbCpghsEgqq3DrOzFnh3MgkxFzCNeQrTsGmUqrJDfEB7132C
 m6a/AgOTrEqn9pGIn685WKvZZLLOTptJBNy7pJI/u6SuUN2aNS5jZ1dNAmq8tjRp6iXtAvoMqAr
 BMBRJOpDa44BpwRCCuw==
X-Proofpoint-GUID: b2IrlPLlmOUcPujOySLg2ETDrZ6s6SyW
X-Proofpoint-ORIG-GUID: b2IrlPLlmOUcPujOySLg2ETDrZ6s6SyW
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b242e70 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=Cg6QSeW1kSSpTkDIH7kA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170074

When INIT_VPU or GET_VPU_INFO fails there is little to go on but the
failure reason register. Dump the VCPU register file, its current PC and
LR and the processor debug registers, and read the entropy and VCE
status registers of the VCORE through the indirect FIO window, so that a
boot failure can be debugged from the kernel log.

The debug window is read as the vendor driver does, without halting the
VCPU. The VCORE registers are defined by their VCORE offset, they can
only be reached through FIO.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 drivers/media/platform/qcom/av1e/av1e_core.c  |   2 +
 .../platform/qcom/av1e/av1e_vpu_common.c      | 109 ++++++++++++++++++
 .../platform/qcom/av1e/av1e_vpu_common.h      |   1 +
 .../qcom/av1e/av1e_vpu_register_defines.h     |  26 +++++
 4 files changed, 138 insertions(+)

diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media/platform/qcom/av1e/av1e_core.c
index 39b8b2c3d216..44c29ab43910 100644
--- a/drivers/media/platform/qcom/av1e/av1e_core.c
+++ b/drivers/media/platform/qcom/av1e/av1e_core.c
@@ -33,6 +33,7 @@ static int av1e_core_vpu_init(struct av1e_core *core, const struct firmware *fw)
 	ret = av1e_vpu_init_vpu(core);
 	if (ret) {
 		dev_err(core->dev, "INIT_VPU failed %d\n", ret);
+		av1e_vpu_dump_status(core);
 		/* The VPU interrupts are already enabled */
 		goto err_deinit_vpu;
 	}
@@ -40,6 +41,7 @@ static int av1e_core_vpu_init(struct av1e_core *core, const struct firmware *fw)
 	ret = av1e_vpu_get_vpu_info(core);
 	if (ret) {
 		dev_err(core->dev, "GET_VPU_INFO failed %d\n", ret);
+		av1e_vpu_dump_status(core);
 		goto err_deinit_vpu;
 	}
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
index 70ecfc4c6fad..c2ec04f1197d 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.c
@@ -140,6 +140,16 @@ static int av1e_vpu_soft_reset(struct av1e_core *core)
 	return ret;
 }
 
+/* Poll the FIO READY bit */
+static int av1e_vpu_wait_fio_ready(struct av1e_core *core)
+{
+	u32 val;
+
+	return readl_poll_timeout(av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_ADDR), val,
+				  FIELD_GET(AV1E_CONTROL_REG_VPU_FIO_ADDR_READY_BMSK, val),
+				  AV1E_REG_READ_SLEEP_US, AV1E_REG_POLL_TIMEOUT_US);
+}
+
 void av1e_vpu_host_int_req(struct av1e_core *core)
 {
 	writel(0x1, av1e_reg(core, AV1E_CONTROL_REG_VPU_HOST_INT_REQ));
@@ -330,6 +340,105 @@ int av1e_vpu_get_vpu_info(struct av1e_core *core)
 	return 0;
 }
 
+/* Print n words, n a multiple of 8, eight to a line */
+static void av1e_vpu_dump_words(struct av1e_core *core, const char *name,
+				const u32 *v, u32 n)
+{
+	u32 i;
+
+	for (i = 0; i < n; i += 8)
+		dev_err(core->dev, "%s %02x: %08x %08x %08x %08x %08x %08x %08x %08x\n",
+			name, i, v[i], v[i + 1], v[i + 2], v[i + 3],
+			v[i + 4], v[i + 5], v[i + 6], v[i + 7]);
+}
+
+/*
+ * Read a VCPU register through the processor debug window. The VCPU is not
+ * halted for it.
+ */
+static u32 av1e_vpu_read_pdbg(struct av1e_core *core, u32 idx)
+{
+	writel(AV1E_CONTROL_REG_VPU_PDBG_IDX_READ_BMSK |
+	       FIELD_PREP(AV1E_CONTROL_REG_VPU_PDBG_IDX_IDX_BMSK, idx),
+	       av1e_reg(core, AV1E_CONTROL_REG_VPU_PDBG_IDX));
+
+	return readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_PDBG_RDATA));
+}
+
+/*
+ * The host control block (it holds the current PC and LR at 0x4 and 0x8),
+ * then the VCPU GPRs and control registers from the processor debug window.
+ */
+static void av1e_vpu_dump_vcpu(struct av1e_core *core)
+{
+	u32 regs[64], i;
+
+	for (i = 0; i < ARRAY_SIZE(regs); i++)
+		regs[i] = readl(av1e_reg(core, AV1E_WRAPPER_TOP_PS_AV1E_BASE + i * 4));
+	av1e_vpu_dump_words(core, "host ctrl", regs, ARRAY_SIZE(regs));
+
+	for (i = 0; i < AV1E_PDBG_NUM_GPRS; i++)
+		regs[i] = av1e_vpu_read_pdbg(core, i);
+	av1e_vpu_dump_words(core, "VCPU GPR", regs, AV1E_PDBG_NUM_GPRS);
+
+	dev_err(core->dev,
+		"VCPU CR0 %08x CR1 %08x ML %08x MH %08x LR %08x PC %08x SR %08x SSP %08x\n",
+		av1e_vpu_read_pdbg(core, AV1E_PDBG_CR0), av1e_vpu_read_pdbg(core, AV1E_PDBG_CR1),
+		av1e_vpu_read_pdbg(core, AV1E_PDBG_ML), av1e_vpu_read_pdbg(core, AV1E_PDBG_MH),
+		av1e_vpu_read_pdbg(core, AV1E_PDBG_LR), av1e_vpu_read_pdbg(core, AV1E_PDBG_PC),
+		av1e_vpu_read_pdbg(core, AV1E_PDBG_SR), av1e_vpu_read_pdbg(core, AV1E_PDBG_SSP));
+}
+
+/*
+ * Indirect read of a VCORE register through the FIO window.
+ */
+static int av1e_vpu_read_fio_data(struct av1e_core *core, u32 addr, u32 *data)
+{
+	int ret;
+
+	/* RW_FLAG clear for a read, FIO takes the VCORE-local offset */
+	writel(addr & AV1E_CONTROL_REG_VPU_FIO_ADDR_FIO_ADDR_BMSK,
+	       av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_ADDR));
+
+	ret = av1e_vpu_wait_fio_ready(core);
+	if (ret)
+		return ret;
+
+	*data = readl(av1e_reg(core, AV1E_CONTROL_REG_VPU_FIO_DATA));
+
+	return 0;
+}
+
+/* VCORE entropy and VCE status, the raw register values are printed */
+static void av1e_vpu_dump_vcore(struct av1e_core *core)
+{
+	static const u32 addrs[] = {
+		AV1E_VCORE_ENTROPY_DBG_INFO_0,
+		AV1E_VCORE_ENTROPY_DBG_INFO_1,
+		AV1E_VCORE_VCE_CTL_STATUS,
+		AV1E_VCORE_VCE_CTL_ERR_WARNING,
+	};
+	u32 data[ARRAY_SIZE(addrs)], i;
+
+	/* A hung FIO bridge times out every read, give up at the first one */
+	for (i = 0; i < ARRAY_SIZE(addrs); i++) {
+		if (av1e_vpu_read_fio_data(core, addrs[i], &data[i])) {
+			dev_err(core->dev, "FIO read of 0x%x timed out\n", addrs[i]);
+			return;
+		}
+	}
+
+	dev_err(core->dev, "VCORE ENTROPY_DBG_INFO %08x %08x VCE_CTL_STATUS %08x ERR_WARNING %08x\n",
+		data[0], data[1], data[2], data[3]);
+}
+
+/* Dump the VCPU and VCORE state on a boot failure or a firmware fatal error */
+void av1e_vpu_dump_status(struct av1e_core *core)
+{
+	av1e_vpu_dump_vcpu(core);
+	av1e_vpu_dump_vcore(core);
+}
+
 /*
  * Bus vote, MMCX/MXC rails, OPP, AV1ECC core GDSC, then clocks. The block
  * registers are only accessible once all of these are on.
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
index 9b051889178c..3efcaf4417c0 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_common.h
@@ -16,6 +16,7 @@ void av1e_vpu_init_cmd_io_space(struct av1e_core *core);
 int av1e_vpu_init_vpu(struct av1e_core *core);
 int av1e_vpu_deinit_vpu(struct av1e_core *core);
 int av1e_vpu_get_vpu_info(struct av1e_core *core);
+void av1e_vpu_dump_status(struct av1e_core *core);
 int av1e_vpu_power_on(struct av1e_core *core);
 void av1e_vpu_power_off(struct av1e_core *core);
 
diff --git a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
index f95ee940640a..3627cccbc299 100644
--- a/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
+++ b/drivers/media/platform/qcom/av1e/av1e_vpu_register_defines.h
@@ -82,6 +82,11 @@
 #define AV1E_WRAPPER_TOP_AV1E_UBWC_RD_BASE		0x40000
 
 #define AV1E_WRAPPER_TOP_PS_AV1E_BASE			0x100000
+#define AV1E_CONTROL_REG_VPU_FIO_ADDR			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x20)
+#define AV1E_CONTROL_REG_VPU_FIO_ADDR_READY_BMSK	0x80000000
+#define AV1E_CONTROL_REG_VPU_FIO_ADDR_RW_FLAG_BMSK	0x10000
+#define AV1E_CONTROL_REG_VPU_FIO_ADDR_FIO_ADDR_BMSK	0xffff
+#define AV1E_CONTROL_REG_VPU_FIO_DATA			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x24)
 #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x34)
 #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_CMD_DONE_BMSK	0x8000
 #define AV1E_CONTROL_REG_VPU_VINT_REASON_CLR_DBG_MSG_NOTIFY_BMSK	0x2000
@@ -138,6 +143,27 @@
 #define AV1E_GET_VPU_INFO_RET_CONF_TYPE			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x320)
 #define AV1E_GET_VPU_INFO_RET_PRODUCT_ID		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x324)
 #define AV1E_GET_VPU_INFO_RET_CUSTOMER_ID		(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x328)
+#define AV1E_CONTROL_REG_VPU_PDBG_IDX			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x604)
+#define AV1E_CONTROL_REG_VPU_PDBG_IDX_READ_BMSK		0x200
+#define AV1E_CONTROL_REG_VPU_PDBG_IDX_IDX_BMSK		0xff
+#define AV1E_CONTROL_REG_VPU_PDBG_RDATA			(AV1E_WRAPPER_TOP_PS_AV1E_BASE + 0x60c)
+
+/* VCPU registers in the processor debug window, the GPRs are 0 to 15 */
+#define AV1E_PDBG_NUM_GPRS				16
+#define AV1E_PDBG_CR0					16
+#define AV1E_PDBG_CR1					17
+#define AV1E_PDBG_ML					18
+#define AV1E_PDBG_MH					19
+#define AV1E_PDBG_LR					21
+#define AV1E_PDBG_PC					22
+#define AV1E_PDBG_SR					23
+#define AV1E_PDBG_SSP					24
+
+/* VCORE registers, reached only through the FIO window by their VCORE offset */
+#define AV1E_VCORE_ENTROPY_DBG_INFO_0			0x4010
+#define AV1E_VCORE_ENTROPY_DBG_INFO_1			0x4014
+#define AV1E_VCORE_VCE_CTL_STATUS			0x5024
+#define AV1E_VCORE_VCE_CTL_ERR_WARNING			0x5028
 
 /* Commands, written to AV1E_CMD_COMMON_COMMAND */
 #define AV1E_HWIO_INIT_VPU_CMD				0x0001
-- 
2.43.0

