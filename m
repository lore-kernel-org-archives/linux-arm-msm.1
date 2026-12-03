Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283749;
	b=Cnmn02sQwPt3Msxs5Vn8mK//nL5C/pFa5ueNYnfq1ewvLlq4CsAV+J7K+P+MRKwNDuJt
	 T5mgaDZExzN16TxPL6s1mj37PYqqY6Lp5fAOubV/464GOHjK2A84CvF6PfeNQDT6hRdcn
	 S47XqPXCLgiGztABq6xCbAjjvSRrgj+apiVUnucSNdIihBoLaQ4i92nP0HLTCgG4Mjyo9
	 ecmU/m9gloyWWKOIHGUnB0r2TRZZ++DQzq0tDFrXyh6zv0Of2i0qRjgHJcP9k+aGsbdKd
	 adxCvq2Ub7Ob13xV6Cj/TKH43+JPZL57LT2BT5oWJ9f1dbZm9+uWlw37F1p1zNI4mBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=;
	b=WURqIXaVW5TkwcDFdOKj1fSrlYyzrz6NuzxVk06tzrVW0Z4r0MHlFSjwT/ga75KYexJn
	 MamUbosUj0ScTbMphbZY7kwgHt0fh0XHj6Pmz0JhR3z/bELecL/gWYE0V+sxksTPXZcog
	 zJh/W9ZnH70GuXbFcx8CfPHmiVGc+1clluT5ssPj8j379q65ImA8+gx6pTQnaEA/G8WKI
	 9epN0sfeNWh0KxELQbCDgpW+fURIAkdE9GWchuJlhlF4IUyderEEYjMUBBS2wWNkOm+6G
	 Svkg/10C1eehtrrAEplXysdnhKYSLNtXq4WItKZl1alxY2vVxe3ZPPJz/PWGBDS86WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmr4Nt7e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mFcvpg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C3B606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C3B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fmr4Nt7e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7mFcvpg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jrSs3224545
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:42:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=; b=fmr4Nt7enQd4L/DX
	1UpmCJNhtEiix2nq9dEE4GiLhDd9ThWMcwTyPvm9ZGATc2CdCKkx3VO4opMr86L3
	4xKVOS+bhgXcIMKnK+G77bKl2rOsZWenPDFL6cBXVk1bL8h/TlzcTecTGnev7Hxy
	jO0ckGlrY8Q1bEu1FMAX1i5liH5YgCqCJY/VCBx+nCCmGoHaVTYz8bQB/qW2jINv
	AntQkasxhj9bzaNn87nwqatLzvzSjYdMoINCVXkXZWcQJ0RD5rGUjV2TqiGYUhR3
	TCWA1pO8rVL/CedAnvjwh/1HkMDF8ZqE9K9pg1A1AmPFG+M0LD2VVrZbq14LbGud
	/mc3IQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyv2ek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:42:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-89e05d31e54so10191111b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283747; x=1796888547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=;
        b=g7mFcvpgoYqc/GvW+CQisY/8rxfLxcOAvl5mDTiXszQelvwwzK9NpVMqAHaUc/5mvZ
         gyC5+7gXvEE93F3LGiot015H4JixmRTVcyqWgx28r8rgc+l0ijSeeQ7tlot+i/78imSo
         2eYiqEe2I9NFZ/rLSF29WVMrshvENF9vAcFoLP+zz5PZZhyuzCtEk0NpC8d16WyzLxLC
         PQZhbqm8igTtodobxUkTfBhin0KLC3akJCyVBhGXqTQ2TEXCFBBIXxWLuCSXOivn3Cks
         iqHu8f6FIeTolepIYboaFttXzVDfrDL/uZWrq5OS5H6D9wko4bCUNTLj1kDWF4CHWU35
         Idww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283747; x=1796888547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIfPj9dKrIw05rjew3YXWvX/Z+14Kc8P1geQpt7exzs=;
        b=K9hY1q7TaklzszVBm9ehipng80Kgl9z/yR2+as9pRcfzkFnCOOfgpNJ+b4UKT2nDSm
         IVAyMjQGM0spKrSiV/oZYX+PXlSLc50FPo91kpHX38/iNEkQ10Ljr1uEfdzXe47Zbp+n
         ACv2XyTLsp6RK6CYk/HLW9Mls9+g3Pcj0/3PoUTg6dF6hDo/MKpw95HQlWMmR3PxYszj
         GNeXy9yGG3Gvj0hXLHT8qLQ2KOEH9aqrEr3Q5QJE8MXpHZGhm4whWhwxymGGYaFrkAax
         uF8XGHZ5eKXbwYkCRcFa66e2py1J6hSr8Oi2seM5vRgM02AwkegetUkxXz/KY0TvkByf
         Sf2A==
X-Gm-Message-State: APuU4Z/8tm8QjwkK0z7yl2h+yoQ40EWCVuibKkZl5DESwP/r2QGphYsH
	LF0fY6zloOS3CxdPn61NsuQgixCyaKWDH+msLJurCXuxGfTDzzaKvDYPZzCrEMDjYbuPJeyTeoj
	dmTcn+cJ6cdhOpKJU4TGrZug1aeJpiQKuXXv+QE8RxVgJTHLmjN99laPRtAhXCCExzXpr
X-Gm-Gg: AZFdTZeNKTdGHSiyJtEFwfz/ii2ZWXotz7W8RU83HwGTp25eKI8ueiRlkLbSi6Daict
	Fuf1EFwFFLryzyWsEU8zCB6DRUViliOEJJepWpR7OKKLzUgEpEzbJ/rXUj++w52lJo4yyOa8biq
	vVzcUpQSbuLqMYwCttJqmnGlYxmpCBi0a8bQij/GF1MDb/4aipEEnQOxt+7S6IVl8veGbOolxWi
	BJG6Xg+WaAWF5X82FdZM0kA8ZJab6dY5IAKz06EOtFUn+61Ikg2ME80ulQIWERQ5T9jK95BiYdV
	g56yXuRdP6QM/jlxSG5wQKuhOi5vXMWtHEsXgfWlHQcLgl7lxZrGvkgZuunNVX4XPl79BV9tuNl
	8hMIuKIa8Yc0Mqk54Kh+zR4jGTKFazoX/mAJvlz1iXsARGiySuIXSCYE9moqN0H/T1kFyBCWuoS
	N3
X-Received: by 2002:a05:6a00:1c97:b0:8b5:a10a:a3df with SMTP id d2e1a72fcca58-8c87d32b84dmr36419894b3a.49.1796283746596;
        Wed, 02 Dec 2026 23:42:26 -0800 (PST)
X-Received: by 2002:a05:6a00:1c97:b0:8b5:a10a:a3df with SMTP id d2e1a72fcca58-8c87d32b84dmr36419878b3a.49.1796283746081;
        Wed, 02 Dec 2026 23:42:26 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:25 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 13:11:03 +0530
Subject: [PATCH 1/4] soundwire: qcom: don't touch registers when the iface
 clock is not live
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
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-1-046ce68c8b0e@oss.qualcomm.com>
References: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
In-Reply-To: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-GUID: krqCxKic9SqPRcmxFAQ_gCQGoiD-LRbH
X-Proofpoint-ORIG-GUID: krqCxKic9SqPRcmxFAQ_gCQGoiD-LRbH
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b111d63 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=hiBRi3pQyqiql1wa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7PNIfBzfSp9T1qUXQ60A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX5wp2uf6SvffY
 N7Xn+L/6TE55bqsVBnsrPZhoUmYPqCObfx066awL2wpA/nVXxC1GTZ0KfVba85WTnQGYVgez8iU
 ZGM2dCzZEc2c2pd3bIeb7MNRJYQuego=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX4F9KzIWhLuEt
 oh0Zx/LRzeNzgV0Rys2FP+Dp1v+NAO2FMMcM2hR7oTylX0agolhskCm2yGV5E244AFx/rd1Iq+R
 LIPtxEnNm/vl/POLsdowKKSDx9eRD9jtuFh7t2l6i/ksuh4aBu2TTIrOb0TJrR+oLtQlVrCQhqP
 8sQPMK4zZqVaxX3sDrDnKIbCPF1Ipd51v6NaCuGcTQE+EZo80mUWCzrYCV+BoCZJRFfjA/B/3Hy
 +iUE2upP1ek/84ujWbUIrAREopkOyUrU3cTxRCXUmYPq+iiTfsu9eZZ5y4Dkxxc8LlnglNaQme5
 r9YHDuG1ldaI1fWLJzSJmUY7DckpaCa4RpCidQxWMnDIrfq2s6Spog83rXhPdl1oN+1SEY0V8mG
 8hbaM0V49vudWQ/bSR+XJ7lYA7C6vRR/y+mWeipr7Wne+wpmIN2u+9h5sO6STbIYsRab7pCQZo7
 tAgU7LLx4yTWG0/jPxw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030030

swrm_runtime_resume() and swrm_runtime_suspend() enable or disable the
interface clock before accessing controller registers. The clock's
parent provider can go away while the controller still holds a valid
struct clk.

During an ADSP restart, this can happen when the provider disappears
before the SoundWire controller finishes its runtime-PM transition.

Check that the interface clock still has a parent before touching the
clock or the registers it gates, and treat a missing parent as a
no-op. Do this check before the multi-master role is handled, so it
covers the dependent role's early-return path as well.

Co-developed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index ad28a0fa345d..bd44d8913267 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2076,11 +2076,20 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	clk_disable_unprepare(ctrl->hclk);
 }
 
+/* Check that the interface clock provider is still present. */
+static bool swrm_iface_clk_live(struct qcom_swrm_ctrl *ctrl)
+{
+	return !IS_ERR_OR_NULL(clk_get_parent(ctrl->hclk));
+}
+
 static int __maybe_unused swrm_runtime_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
 
+	if (!swrm_iface_clk_live(ctrl))
+		return 0;
+
 	/* no bus of its own; the primary restarts the link */
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT)
 		return clk_prepare_enable(ctrl->hclk);
@@ -2159,6 +2168,9 @@ static int __maybe_unused swrm_runtime_suspend(struct device *dev)
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
 	int ret;
 
+	if (!swrm_iface_clk_live(ctrl))
+		return 0;
+
 	/* the primary has already stopped the bus clock */
 	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
 		clk_disable_unprepare(ctrl->hclk);

-- 
2.34.1

