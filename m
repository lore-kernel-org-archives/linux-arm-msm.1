Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398414;
	b=hYlyK/B9gSKwNjaPuPAwU6KcF4O8EO1FV8s+AENQ2AtUuhcgiT5Gmov7w/kfVQXX2Fky
	 raRSTaBpcGjRUyofWljmbuDHM5KBu20m1X/8Wr3QEdvXBHF3j9VcnMbWL6ThPHSMOlG+W
	 Eh/SB/7+LzGqdDFZZZ4F0N7+O8WqN3ZHNBAhQazMyoYIT6qlCEJggs5rHca0wb8Rmqnkp
	 vK+zcEOH8lW0dom0TqvsOL70LQtauz85bNCTDcZ3W8SPMkwPqZ7bqtOwHqTLj/o7HxCWC
	 b3KP5u+W/LSjy/zEKldJCFbnx25C4YMt1F7x/u5gX77DRL91bM97eoFdLuL8xU9U5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
	b=gmvp1aoZNFXPj5yd1VRkgHBtIrecj6DFS5eFk5MYG63Q92eRy5x8t//vg21Y3ibTHhS+
	 1b1eYQQHCVocsCXM9fIQcKqYrVVJmYhfBuCO9HO260EGfdypk3+s5+N+z65ujdw5d810Z
	 tw/kxjHxPpoi2Sn2hdGUd5TRIQzOuLAAhH2xlWHWSgdz6o/8sJpXZX0gYsRvkzV1sF6X0
	 Km43ZxKv8Hj7AmYhtscawRkPXsOcwKGFKM0KEPtjuYLsteD4Oy/waATlaRvLpHlp8Jm8x
	 TqQosd6cg3XMPz9x3yswOBknCXVdp/0nEJy0dQrNCwLWBO/YD2mOkNC7qcO7oXfbL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzOn37Lz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C5A606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14C5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kvnf1zMk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SzOn37Lz
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bbXD3735008
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=; b=Kvnf1zMknpKJRHbX
	XlsoMKTLrddprGqHACEOygT7JNHBK1XQGEbCoWzwUqQ5ZuYC0JN9XLI9wEurTfgZ
	mIwoiZfWIsmt/LtLFWVglcM0I9mdwLewehLnCS0D91vy2WJr9eeSA83O3CNlMsVs
	QpLsFD7YgNdKki2MShULyoedRjP+aHNNvGgnjYvwD7avtUEYqvxWEB/EkTGcOXpT
	sRFLDvVsgHDucFm+uopcBUOM3U3BF7Q6Gf1PnadWGT+6zYcozvdpNSl0x9guiqJF
	7vmYqjrFVpc5/RPCCuZ1aXdf52oKQtyWgpLkFbs4cDi2pyl+er7ADvtfEVmDvLbo
	yHmSIg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yyb89n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:20:12 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso1542466a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 21:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398412; x=1798003212; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=SzOn37LzDOf5RUq4xHnmoT5/Y7v8u5Vt7kcHj3hCmv8jqw7pKneanj1Z6wUio1RrSJ
         n/aVGyOL2YJRgLWqyTd8Uh62KQxc8L6v9ZZYFQY9aL3il26CLEoADcNWeYScQpuHXDUT
         taRfF8n/Yzugk1yOQ5W2nFX7EoqeOcwoCz0znk+Nc54ccnLOy2RS1cNdbOcarkJBIoKa
         EALuxZ5rrFZxLCQmHh0q2DxUnj9fjT9pvUHr4pf3PCUlyNqyAz7hSmoo3+0+wKbndcvy
         XhDF/7hVqPjsR22XsIjCBfxEKfB8+kInvNRjZ9nET80SFjqPI2qP6Wde/9lcMuk7WPlC
         E9/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398412; x=1798003212;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7+NZXfWPevYDjcUT8RGt4I898OgTrrPFlapVA3C0HI=;
        b=I+SbbcCR1uVcIyIfoANMH/DYyqcEyAA3rUqKI9bgMiPd5e65H1g8JAyke4sItQqsG5
         iCzOyCASTHfM1t02ZiSn90tg6fpfuj0GW1CDZMzOGl3lG4P3vcehFsCkfmma5IWAiCpt
         F6t9UcbZ9W8rO1eVL1ZIIpJASVsQR6o3g+cdnZnqGVOGuq5ObfpZxvmCUuFujMi7Adne
         t3ldUE/8EbvRFB0JkcdSA5Vk0IE8KniJ+2r3yOPoq5L2UUdSmAiGycBU+1hICqwD0IL3
         1VHaJCAkuCKwnRm7sXEP2iHNhzhSEJScTo13feU5bwGrcM98f1lSrRiyCx6XRZNU1Jmn
         vIFg==
X-Forwarded-Encrypted: i=1; AL+hErE/Pgi7OGlxvSlo9KT3xVFXDwuq/EvTR9x9CLbN1LJE+zkxyGRqs1neAkkwp9tlqWbtSMBmtt1KvyCphxw7@vger.kernel.org
X-Gm-Message-State: AB4q+uGK0zON72Q55QbhFC2A3WmHeShcaxXmDE68LRLVabDkl2AfILcT
	0ic8HU956iiSf4To/uqyCYd8BPHFHsaQQ8oBoVf7XvIqPVbjNhyD3AbadTMEmkQ/dFPTodIA6DQ
	aRYte6bLxUKLSUDT5GRbYDVdWUX+H+NAg8NqN80hbtrgWj83FTALjyK374yb9y5X8e1O8
X-Gm-Gg: AZFdTZf3LA/B79Q2KAwkXGhyZ69RY5lnofZhczgTI4yzJwvacAsj90lJmPViy7wBVS7
	X3XX6d7FBqf7Y4KIDHtesUSrrY8Xi8QK4L+7ZssSP/8BjvEE4IJJyocJKvQwPi2PNIC9xPf18cJ
	1DSwbKNI3ePD0KUM7K/LTs8bB3pd0fmXrxy3VXw+7PU3FFptWaONjOd2P2LN5+S6G3ELlGlGRhz
	GgTRIFY7ohHxtMy24OqvqPaoDcEbIExDZy7H6fBLpWZPaS99IgfotvVkVNkuzi6CX92wewKCs+A
	w/89+uFV5sFZYEXjBJqmVaf7cVJH9qO8WlcuOKhcxquGMEuLjiNIh4Nnf9amdhgO2gTSCk8T7fd
	01Dc/u+frbAh/156ZXo6s1nt4O6U9Zr1szF0Fipwc8rOeJsq+KO00T6C70JMfr36jH52dUaMOhs
	g531lvQCuu11uRF3kBhrL1AxPStBgu1tM3Ukh4jLtGKCpL6y8dwQ==
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647310a91.15.1797398411984;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b94602e664mr1647288a91.15.1797398411404;
        Tue, 15 Dec 2026 21:20:11 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.20.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:20:10 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:58 +0800
Subject: [PATCH v26 8/8] arm64: dts: qcom: lemans: add interrupts to CTCU
 device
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-8-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=769;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=H7DVeAEbHtXjXTSFqCLHvC7U2tJyZH+fovXbYP6ztKU=;
 b=rkqpOxU1QMyCWJJmfU4G+s7PA8FyHpRRlGJFttSqGo6XeA091j0uopbAl5IYY1sPl6zAuhWXK
 Q0PTiYopM8qAW3oDjYsfCN2ugScfP/hiH2U8Mcg/0xL68ZPSFoarnA7
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b221f8d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=gBkj9RZkAcI1HbXH1KoA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: Y0RWtY2lMV8s6H_R85QdUchdtVwC6C3c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX/Rhra9t+QB15
 r0GokY1ptTO8FVMve7cay6pme4UkRGQhn3TIANMebT79iZB7u/OzEkyagPjV95liMPFrqJguPNN
 N9NTuu6YmuxO0z3AzEWJRz3cmnsNSn/l4W/0TzazOfG/Crm4d6GvCpFiSb733Ciz5KUv8aRxSqe
 MhPChp/ioFH3q56J6Hg5mioCoRNarOxhB8wR1zV5vZJspYLOL9rVNKUwlpQsEqQZh7QyRvFEybj
 V+SyP5jBvsOUwS08CL6n5R9VoZO50VYYt7lYWqxuX0YhlZK125/c2WE2qlo1A9Pw1XoRUHmzPJs
 eIQExzIXgirH0bvv8Q6tGebRVQUYF45SkhI7GLo3IpA4nz3K+FApTzVBE9nbBA9nNI+nkDdOJzo
 8C36Bd48xgiYiysvEzrKp5iICe9nuHmmZmh3lX4OT1tBXl1MU8Nbe41KdvHPR5NyiI4ElHXMkzU
 0vfJVH0ZixpfjAvnK7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX8YUKeGVQ8N9U
 ImV8nrkmLAaW/nbD6bELfW4TRPIoDGTuADbsywsnqDfRrKX7hmzX++7jAtJvSmBDvynfgYSIVft
 CfiyhWuC4tkyXVPRxqCebOWdKHBHeSg=
X-Proofpoint-GUID: Y0RWtY2lMV8s6H_R85QdUchdtVwC6C3c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add interrupts to enable byte-cntr function for TMC ETR devices.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..0f2c4879b4f8 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -1771,6 +1771,9 @@ ctcu@4001000 {
 			clocks = <&aoss_qmp>;
 			clock-names = "apb";
 
+			interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
 			in-ports {
 				#address-cells = <1>;
 				#size-cells = <0>;

-- 
2.34.1

