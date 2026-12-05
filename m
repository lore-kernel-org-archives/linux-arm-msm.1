Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438224;
	b=aC8PW9tpK3yO3MVOCwrU4GtXWlrGXsqgm2A2mePngAD5v3q2ZTlbEGR5PivmhmHk7o3/
	 P4XdSFMT2yIrgFBPr3E+UDNOG680Us1HMSmBmB2Xq9INDfIl+xCTNNsRhFz0GLqCBTSi9
	 jv/Li7WJ6J94vSwR4rJUHyG7J6jTQ450q+RSMxSPeFfE30uLMkCYexWIul+GLnDPxBPhE
	 CvP6wStZtKfJESXE0O0qL+2OMhgVpMPL94Ezu6OD+zQlaueGea6O/o6fMT/hfyZ6Tt1os
	 Vsr9o1wp1WfeVMsvKPvjygYL19r1Z/1+0lhc2qEQiPpNOz5qM4YinFQ53Fw5xCWeRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X9e/u7TGk=;
	b=KC04ZF/iqe8lIJpT2M+iRXwLod9fXrx5hWZo0td5DHyoR887adtMNdKqOLQOgi83E5qO
	 Hi107RAKiYw7v8rbHX6X6eR+KINp08IO0S6OhTzNqsBBV058VG2t2XzRqdq3LTUW6BtMb
	 es7Jm3JkAZCRgcw9W++7KrPmavZtZ/uVnL+yFoT6Rw/KHj9lusJzjL6hObka6cDyyP2ix
	 xLsmo+RvJ83YPFO2rSFiray+LLpyBNLcriwWG8hO76CUSNM+3NrbMNdxDAZQEY0Du2H6m
	 kuT5oY4nCSl4tNoQJOqaJZMiQzy+jEKm2ykM+ctp8wAfJJtHXKxu8IyB7iHxNfzE7+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmOBNkSI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gyptL/27";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABFE606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 02:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmOBNkSI;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyptL/27
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B528pJt832387
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 02:37:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X
	9e/u7TGk=; b=gmOBNkSIYyFod/UhHIaFO/CTDs14pB6yZog92fBzvUFr5uL1R7N
	ilarlSUw2EK9JI9vltfvqkm8doFiuS8gCi13PSwSAnX+0YHhp4AT/bZuonTXcomV
	QNMcw462p050wA4jkw5NQyN1XvqiFA7oz8xdsL7HKHk8xOFbkrPi/m9+GQ0f4xYo
	JEAa/Gxgf7urVNoo+qOTp4A7FYVV6F/EXoZ7ST+7K8kxMUal++UNhPHLx9UFtyv5
	Sc44hXJag4iwA1aF9skl84QpkTx7bx+wjIv84jQYWY3Lqosgw4KuZvQ4UIqUPOzO
	zym6snzsZFog2JRHPTHHgYyOc+3UztxBpdQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc9jr01mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 02:37:02 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2279788eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 18:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796438222; x=1797043022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X9e/u7TGk=;
        b=gyptL/27g5JkVIa45dS9qKXYbqP2+je6qBZ9I6MzVPS0dmeA841zyXvRGUHzpp7B77
         U3S8Cf0L9vuQu2kzua3X9Z2BxP3stlm6z3M034FO+XOEnbIccvtl6pDQeKvVErUmS2s1
         N5lGGonuQRHzeIL8fMjt98qJOYAP13QjMuhVcso97uU9Z7yexdqHI3x8v/RAfw6x6/6q
         GbPxohyLe8hRhKUQiYaabdGd2qAq2oE8R6LdRyKR8qiczM9NMVxcNPfrgCnectzUF+x1
         1axvD1iclhWypBkxJCkveGCROGhrbN6qVJ6UJLG1zA18HtZYdFRgc3RgFhK1K9p7CxGe
         7IVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438222; x=1797043022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG5hJJHLTEZgIJ+nf2c41cOwoKTYN0re26X9e/u7TGk=;
        b=qpHVGFu0w8RkCoBqhBaLJHjJCTGmt39rrREUvwNe5bgGKHWvMZ9Waq0IsTwn3mSwJf
         HvyzSZsEmmvw7OSJoQ5qzNRHiHymTdJmohv4Cx7KmdCdFyDFZWvjU18hkH5YYvoI866t
         6gJVAJXb892t0DVZT27qHiQjaX8QvRR9o6UpiNpW0e1xnUBzsRS5aU03nwkij4IZeqe0
         r/RG2C7RzL+jS8AaHLBpzBAWegtsYq2Kr6tMEnEumEI18Z/VOhlJKnNBsKC+hgroqx/K
         WayWyrEk+GR0YvYDVeqSRomXvf6g2XtgMSSOp2K8+EFBi4lXME8MxiICN59JXVWrvmxX
         OdoA==
X-Gm-Message-State: APuU4Z+3TZU+2OKcJM7K+iQaC67smUm01X2rjx0LG+9FXAIDolSdkwuf
	eZHkw9DT4fqOFMekXdHrn5WRuT4y8WYW5dO6EwEgxkiMsoGN2OsHFX50RszCBCuZ3llvMsPxMKT
	4zdJKlKkOdOLUZvMmfsbriUMl5oqu5pu31Ha9tZQyu/85Kr9c5lXupVmVXORg4ZYPVPEC
X-Gm-Gg: AZFdTZf9py6DqemXGBeWJtWEOJ4qI94WKuYzozZ93IxB+bkWfkH92eGP82nJVpQM3XB
	nTJv6+GpUgPJ+Roi9rOtEYTOn2qqgNcSqCaFG+7hoLin4ddPYfD0Jt/EgGRRC/1br+7s4LxHeJP
	XAipo0h7KWUmG5I/BBjWIP6LdvCwKK0TrWr/a4Az/UorxhkYuJV8ERqueZcnP+Kx8OPaKxlhEIi
	LaZIv1m0xWtxhcDuUvF8qkEXBaWuR+BJCgmVOIo4wt2Y98DWlPW1GMHPW+ZQSGyr6VU2qvDKrp3
	15MGqYL8NIubfpOJlnvFMMhEWobIWeFfNUPsJM3jnOs80f5+dLqPGHRhEYwe2qiCjLM5ON/Tqpb
	PCmdSWY+/gbM0Eh9+BvgkEt2M9pJ0KIieccoDy7j0ICzknYPldQ9h0eRf3BZ6RdyiKHzVDSRmkD
	AV
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3846413eec.14.1796438222260;
        Fri, 04 Dec 2026 18:37:02 -0800 (PST)
X-Received: by 2002:a05:7300:56a7:b0:374:ba43:ae2e with SMTP id 5a478bee46e88-38752162d3cmr3846375eec.14.1796438221579;
        Fri, 04 Dec 2026 18:37:01 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17733792eec.7.2026.12.04.18.36.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:37:01 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v3 0/2] mmc: sdhci-msm: Add firmware-managed resource support for Nord SDCC
Date: Sat,  5 Dec 2026 08:06:46 +0530
Message-Id: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-GUID: APWJzskTrrA7YakjPl44dlkyXNz799Ib
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfXxYvKaXYNqGci
 N6BIo1OMLAuwz4EbvmxDZ0Tiq4+NyIUnvnnmCahphrZJxcDrodtMS/QnIMjsKdcQi+9LoUNhEIP
 T6ubA+aoPXrfHxBpTb8cfWwnxwBqOTiT8AQwuc47exmQvwrkNucO1/jNDwSoViTcwUmsCG04Usr
 3ItWnWxxcaWKQM87i6jh47HxG/uApc/ZynlpMmeKwRcXkXlIH3E7ow8TdObCCqJw1UCZ0IeU65t
 jBBi6gI+eCYip1SOZ7/f3k7fBDjOOX0/JFO1tDEjWePgExC1omLabtx7EEG6XjpufuXeKlD92qN
 BtRbL9Fd3OXHDDj41Wa871XBf3w/WehPMMhh2oGbcOfsolPVc2dBkgyyBzpfZEjZrcEoodkJbCZ
 XPr7+/HlTxme8h7+FUrGtbtG7FLtP4CivB8jJBrwYzPBdKJ6ZPMWS8WE7Gefi+RTmZ5uCR915tE
 UN9adJpg3Kxc6dDHTBg==
X-Proofpoint-ORIG-GUID: APWJzskTrrA7YakjPl44dlkyXNz799Ib
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX7j/RiOgplwra
 a739mJoHoInDjLo1o0/yBrPonLEI2fTnO4JWyVD077GZ3El44KEFYTDazkMnnIuSVyyGbm4GCbo
 qhPE9kLLG1HX4zwnW2aelZnabp6rfdg=
X-Authority-Analysis: v=2.4 cv=I4rw19gg c=1 sm=1 tr=0 ts=6b1378ce cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=hNDKmeto-yZLI-7jkN0A:9
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050010

On certain Qualcomm automotive SoCs such as Nord, platform resources
including clocks, interconnect bandwidth, resets, and regulators are
owned and managed by firmware rather than directly by Linux. The
firmware abstracts these resources behind logical power domains and
exposes control through the SCMI power protocol.

This series extends the sdhci-msm driver to support this
firmware-managed model. Instead of directly programming GCC clocks and
PMIC regulators, the driver operates through two logical power domains
attached via devm_pm_domain_attach_list() with PD_FLAG_DEV_LINK_ON:

  - "power": controls the SDCC rail. The device link created by
    PD_FLAG_DEV_LINK_ON drives the full runtime PM lifecycle; no manual
    pm_runtime calls are made on the domain device.

  - "perf": the SCMI perf domain driver dynamically registers the
    supported clock frequencies as OPPs by querying firmware at probe
    time. Clock rate selection uses dev_pm_opp_find_freq_floor() and
    dev_pm_opp_set_opp() on this domain.

Patch 1 adds the Device Tree binding for the new "qcom,nord-sdhci"
compatible string, documenting the two power-domain properties and the
absence of clock, interconnect, reset, and regulator entries.

Patch 2 introduces the firmware-managed variant in the driver. A new
sdhci_msm_fw_v5_var descriptor is added with its pd_data populated;
probe detects this and selects firmware-specific platform data and ops.
The new ops implement clock rate selection through the perf domain OPP
path and route suspend/resume through SCMI power-state transitions
rather than local clock and regulator management.

---
Changes in v3:
- Fix uninitialized ret in sdhci_msm_runtime_resume() [sashiko-bot]
- Fix unused label out in sdhci_msm_runtime_resume() [sashiko-bot]
- Fix ignored error from msm_fw_set_clock_rate_for_bus_mode() in tuning [sashiko-bot]
- Switch to devm_pm_domain_attach_list() to fix pwr_irq use-after-free in remove() [sashiko-bot]
- Fix log messages to use desired_rate instead of pre-multiplication clock [sashiko-bot]
- Fix %d -> %u for num_pd_names format specifier [sashiko-bot]
- Fix probe comment to describe PD_FLAG_DEV_LINK_ON / DL_FLAG_RPM_ACTIVE correctly [sashiko-bot]
- Fix Co-developed-by: trailer missing hyphen [sashiko-bot]
- dt-bindings: drop reg-names from required [sashiko-bot]
- dt-bindings: fix 9-digit reg address in example [sashiko-bot]

Changes in v2:
- dt-bindings: drop redundant "bindings" from subject [Krzysztof Kozlowski]
- dt-bindings: remove driver implementation details from commit message [Krzysztof Kozlowski]
- dt-bindings: document that CQHCI is not supported on this interface [Krzysztof Kozlowski]
- dt-bindings: drop redundant description from iommus property [Krzysztof Kozlowski]
- Fix host->runtime_suspended not updated on fw_managed runtime PM paths [sashiko-bot]
- Fix NULL deref and PM refcount underflow in sdhci_msm_remove() [sashiko-bot]
- Remove redundant pwr_dev RPM refs under PD_FLAG_DEV_LINK_ON [sashiko-bot]
- Fix unused label fw_detach causing build failure with CONFIG_WERROR=y [sashiko-bot]

Anjana Hari (2):
  dt-bindings: mmc: sdhci-msm: Document Nord SDCC
  mmc: sdhci-msm: Add support for firmware-managed resource platforms

 .../bindings/mmc/qcom,nord-sdhci.yaml         |  88 ++++++++
 drivers/mmc/host/sdhci-msm.c                  | 189 +++++++++++++++++-
 2 files changed, 270 insertions(+), 7 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

-- 
2.34.1

