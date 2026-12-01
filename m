Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139119;
	b=CRdfE2pxqmgIAHKa5nh9v0FDLsGc4vPT4Qpq9jSPxW7hoRZKOAKXhCHS1ZLfqNvMu50Y
	 JgOmrmXP7XiTSM4LCGmZ5o8NwO0I7eaXQW0JYvcd8n2uRsyUQ0uHCNcPnV17iEyBK0tnU
	 5o04H2j2NK+bZVRDE7Vdhs9TPKK1lhp5JMpKJAbsA3cl8lIfNshN13aWGg74LWPwuHwUP
	 s6DuF5Yy66yBVU3ZGCyyRCJB8R9mE4T5K4GCq9sr5otvwLM3zGtBFaYucHqcTBtSAldkY
	 VbPWlf0HC9vcjm7taRwu6gMfb1f3ALqvPjPFioxEFuy0G6MUG4kRLPNZEt/l/QW9+wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
	b=4RSvluK2+VVicZMWrl9Dcz1bXZwdiDXOfZEWfdv99yeyA2hlbbzmlrCO7fMJLeFBxTEm
	 WgA+EP5bJadTb4cv+vQ6gnAK67y3UFg8RCcUKjzR7HXVgErK37mXxNO26tFHXbpUfP30g
	 NJa19aQqYB0im5p56xifEN4XJ2je2Nwp9owj9AoSMnGDv4kzJYBDeXb8TZwI1krpZhJ+5
	 uLqqsfihFfNzrFJm2dwsbXtux75gg5G4gWZ+pEkzTyQcP5XtbzwYM/Eme5EC3lsUiHxfM
	 ikGoYLUXG709EkDj6U9c8bpb2aqeiJn9lRtHIomz6siECtUCVNte194GCJzjtwKFc7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaOQXKZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDMF119S;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158C4606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OaOQXKZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jDMF119S
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lZH085482
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:31:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mn8ZR1jij3ezicmi0CQJJy
	KVSd0MQXH0x18COIksDMM=; b=OaOQXKZvqn2hH3FBgV4RWteosLi8/V7n7RrdOB
	JfKdMGUVRRec/4JZMuIAFLniwNw7R/Y0mt8c3k9qoTxXCRYj/A3reGgqKh5cbVSp
	8eQeE5Yoh4yCeZSVcKBqOKOX9pcACvetsJ9edvLxFqBTvhAmDq4HdXjLHarkw2Gf
	7aS7OY7P95FUmIHV8RR7RAKr70u+ob4yet5ITAh7Bvi+BCUBZBGoh6vTqX26q1T+
	dirYA/zNMFDihOSlxiwbR9qlWUUy5qKaruKWAkM9LiuDGqw5CP8PoOrZ/O6WtGgL
	adqAhkCS1BiqgWotJ/caQr5piycqrAxFUuBgAKRfY5oRZabA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7930g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:31:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso17595106eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139117; x=1796743917; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
        b=jDMF119SmkLtXt3FyL0frahYclefuJWNPlh2o8DbdMtFpF8cT7EMR68a9UiC7U9cf4
         Bp/4XHsSi6qatdNgsPPOTQu1SnQzsVUvTeV0wRA/vuofR8WeDB4st3VwRiApVxkYrQrW
         zQiL6paIxguLAEenZJZLOghmKhrAClDMb9aUWjtRUn+zyMwbsOSauIf5ZpqEQBvvn3mU
         ihpUFhgPIz61ZUcvW0sKvfJnDNN3U4F5RwLWRaNDNFFTPrvZ1a0W+IfumTmJ5C0gGzeI
         9kNrAJ1cgHfQKCHvvBq16Ig+WZmQ7L/OQ27ts4ioQskrxRFuqOjCZWxRKnsjPXAyTMnu
         TIFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139117; x=1796743917;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mn8ZR1jij3ezicmi0CQJJyKVSd0MQXH0x18COIksDMM=;
        b=lgcJP0LbouXCeydERLlvGFXnjatp9jsSioJAFA/aukOikOb/bPPCovO/dULIwctC0Q
         +amf5wYbuElb39Hyhe0MHanxS75sUnTrDp/RfLIhJ0PfD4B5JNlj+pRXM2B1qja6VyUQ
         Hr6PDlD72XGtsoOXgUZQBsIKOHMqKKi7T9J/QjrDpo7VecnSoEkr97RrPuwCYcQ8L7Kd
         FAyO2PTu/MlAbPqyi/BuTluiyvC82Dpi9BbtXn6Pd1o46UvQ48GJ926pv9n4lrKNsOJ6
         eZAWcLM3mAXM4pQqzj5dgpjaf9QLnmmwtscbvWx23apm0K0XqZEQvVMseeQFUjQFIx1o
         wsUQ==
X-Forwarded-Encrypted: i=1; AL+hErEAT4XcQnOcd29WZJ9vyzje0Wm4V/HNXmCAjG7geJzOC+PPhiBhZYCDILAOF2bE0PlgnBnRKHMa9/wD50TW@vger.kernel.org
X-Gm-Message-State: APuU4Z/J5PP5ILIwzqkf4G2pSk7GE+D8jjKCFK3sS+PlMQ3PY7ODvsOB
	v+90tCzaSfWw8ODD+j8rlnszyvDBeke0bATxC1JSW3dP/UiC32lAPBP79birKNCQhhA4fobtnmk
	haSLKir05acGgwoVTAbVEEQ3BmpWVAM97TE14vYofzGFdQ9HYSYeNa7b58+xFCdYZyQqN
X-Gm-Gg: AZFdTZfBZ9oFn3BXsdE41R/jgTafCDy4FwreBnauFCOZHYFIL9jN3fPtaXK03SQCyds
	owHAx6lbzWsrdhCkHnTLSMsrb3be9u2AcGN+9gUkdmqSZczyhdFHvtJoj5qjyIuGDqKPC+nQWig
	ePfJvB+wZUffO44TFB0Da6dkQV1uOoScTYlvJA7QWqt0q9i7vbjMZZuvHp1qzrXzbEW4LNN9Fbm
	0K41RL+AfdlH4882FOHAZS1AD/chQ/XImkUvt6jAlha2Yg7B1WuW48ppk0tEfFTAcQkEX/N0sS3
	OD9ncLjUQiNTkN1amW56AEQvnuxdA8PwMbhEoAxSeO+CWDLND5G7+FDWLB4iSGAhjIl9GTdU9Wt
	fpmlowH2vwy6pwQgKLs1ofwa2H2GfnBswL6FO+vYTGPKfXxk2fvJc4PgMSjDKIyyWs8+klxxuPd
	0AokzN
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr21138682eec.7.1796139116462;
        Tue, 01 Dec 2026 07:31:56 -0800 (PST)
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr21138623eec.7.1796139115633;
        Tue, 01 Dec 2026 07:31:55 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:31:55 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Subject: [PATCH v5 00/21] iommu/arm-smmu: Add interconnect bandwidth voting
 support
Date: Tue, 01 Dec 2026 21:01:30 +0530
Message-Id: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFLoDmsC/42NywrCMBREf0WyNiVtmj5c+R9SSh5XG7GJJmlRS
 v/dpC4FcTNwYObMgjw4DR4ddgtyMGuvrYnA9jskB24ugLWKjApSVITlFfbjOPXaBHDSGgMy9Fw
 pHeIMq5ZVNaMMWlWjKLg7OOvnJj91H/aTuMZNMqbGoH2w7rW9z2XqbUd5XpBfR3OJCZZcNACNA
 CLo0XqfPSZ+k3YcsxhJ/rdJACWsqGibq/bb1K3r+gYh2pJWJwEAAA==
X-Change-ID: 20260516-smmu_interconnect_addition-d9567535e9d7
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Val Packett <val@packett.cool>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=8902;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=quCcDRTivDOghCf10qm/UK5+sKNeL8aqlD2KNFuHtqc=;
 b=lXroko2ZfDXT99kZ7cii44qk8ikwX3I3qxIN2GcP9bx6+VVFfv5P0X63BDEmNGh3/VQ3l4205
 k005+wH5cKcBSlCnjzH9YoeG8VYSzQpMHTC/7Ed+DAzqP/dXnphrhdc
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4wn2lck5n7eV
 S1Lb6o+CUP/gqDCObNuT4TLM1vq7gfryeo6aIBv/6IVRa7QzQjxsRuFmUWJAIr5kfimMXAin/Xt
 QcixUGyjsAS1HdMQuVitlm58Aaoi0v6KNiLugev7EEj2XTWJogs7eDZPr+saUW8dEyZdN1w0RM7
 ZtpVRiggP6EPXp7UPQsMTQA/kW9Y0IyK4nJYJnungSSFvr71T6Okb3mJq91s1lEL8Zmdi3ei9fm
 si5y5ivtt05uMTmLbuoHE+s7AvjjTxqZRmARYUUhjAw3WtiF5PJymVnYvK7aVb8H6hT1lRW3N4+
 E8oQWDeD3WwQv41r9UcpJrLaTyygQ+x2DXgYdp00oeN/in4u08SHtP6L/bLjqwcGPpt94jOjs49
 gc1qNxiWPx9xqXTb1WciJSzFHk0bB0tE6vvlpPm8pxdEIl00sBU9l42OoXO9Aef3VGSJqKmVYDY
 zTewtNrZu4Q3bArHAHg==
X-Proofpoint-ORIG-GUID: 2D_OWhEd28T23NYJiIM5exzxXyiYRGZL
X-Proofpoint-GUID: 2D_OWhEd28T23NYJiIM5exzxXyiYRGZL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8mlusGHN4MOW
 EqeiyL++z/O9Z/2CMr1Of4leG4sCu7b7ZRrwSa9jEX1/0JZqebcw9JpUWVUlkDPEXz1vIych4Bm
 wmma8F40nAnTitGghqPJcnD/ACuJMuQ=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0ee86d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XLp-2bVmR4r6Ik0PVnMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Qualcomm platforms using the ARM MMU-500 as the adreno SMMU,
the GPU TCU is a separate hardware block with its own AXI master
port (alm_gpu_tcu) on GEM_NOC, independent of the GPU rendering
data ports. Without an explicit interconnect bandwidth vote, the
GEM_NOC path to DDR can be left unvoted during sleep/wakeup
transitions while the TCU is still active, causing intermittent
SMMU register access failures and SError aborts.

On earlier platforms using QSMMU (SMMU-v2), the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

This series adds interconnect bandwidth voting support to the
arm-smmu driver for all Qualcomm platforms using qcom,smmu-500
as the adreno SMMU, starting from SM8150 (Snapdragon 855) where
this topology was introduced.

Changes in v5:
- arm-smmu: Fix runtime_suspend() clock ordering: call impl->runtime_suspend()
  before clk_bulk_disable() so that if icc_set_bw() fails the clocks remain
  enabled and the device stays in a consistent active state.  Mirror fix
  applied to the shutdown path. (sashiko-bot)
- arm-smmu: Fix probe error paths after impl->runtime_resume() succeeds:
  convert bare 'return err' exits to 'goto err_impl_suspend' so that probe
  failures cleanly release the ICC vote and disable+unprepare clocks. (sashiko-bot)
- arm64: dts: qcom: lemans: Move interconnects to lemans-embedded.dtsi
  where gem_noc and mc_virt are defined; fixes build failures for targets
  using lemans-gearvm.dtsi (SCMI-managed, RPMh interconnect absent). (sashiko-bot)
- arm64: dts: qcom: eliza: Add GEM_NOC interconnect for adreno SMMU (Abel).
- Link to v4 RESEND: https://lore.kernel.org/all/20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com/

Changes in v4 RESEND:
- Fixed accidental gfx-mem interconnect-names field removal on some
  platforms during rebase.
- Link to v4: https://lore.kernel.org/all/20261120-smmu_interconnect_addition-v4-0-cab8ee8be0b3@oss.qualcomm.com/

Changes in v4:
- dt-bindings: Changed interconnect constraint from items:-based
  compatible matching to allOf/contains: approach as requested by
  Dmitry Baryshkov. The new form matches any compatible string
  combination that contains both qcom,smmu-500 and qcom,adreno-smmu,
  rather than enumerating specific compatible strings, making the
  constraint future-proof.
- iommu/arm-smmu: Moved qcom_adreno_smmu_icc_init() into a function
  pointer hook icc_init in qcom_smmu_match_data as requested by
  Dmitry Baryshkov. The init is dispatched via data->icc_init() in
  qcom_smmu_create(), keeping the hook architecture consistent with
  other Qualcomm impl callbacks.
- iommu/arm-smmu: Replaced #include <linux/interconnect.h> in
  arm-smmu-qcom.h with a forward declaration struct icc_path; as
  requested by Dmitry Baryshkov, to avoid propagating the full
  interconnect header to all includers.
- DTS: Extended platform coverage from 4 (kodiak, lemans, monaco,
  talos) to 18 platforms, adding sm8150, sm8250, sm8350, sc8180x,
  sc8280xp, sm8450, sm8550, sm8650, hamoa, kaanapali, glymur, milos,
  hawi, and sar2130p. Note: glymur uses hsc_noc/MASTER_GPU_TCU
  instead of gem_noc; sm8550 and sm8650 use MASTER_GFX3D instead of
  MASTER_GPU_TCU.
- DTS: Kept QCOM_ICC_TAG_ALWAYS (not changed to QCOM_ICC_TAG_ACTIVE_ONLY
  as initially discussed). The GPU TCU is a separate AXI master on
  GEM_NOC that may fetch page tables from DDR during CPU sleep while
  the GPU remains powered. Using TAG_ALWAYS ensures the interconnect
  vote is held across both active and sleep states, preventing the
  vote from being dropped before the SMMU is fully powered down.
- Link to v3: https://lore.kernel.org/r/20260706-smmu_interconnect_addition-v3-0-afdca0125a65@oss.qualcomm.com

Changes in v3:
- iommu/arm-smmu: Moved ICC voting from generic arm-smmu.c to
  Qualcomm-specific arm-smmu-qcom.c via new runtime_resume and
  runtime_suspend hooks in struct arm_smmu_impl, as suggested by
  Konrad Dybcio.
- iommu/arm-smmu: Moved icc_path from arm_smmu_device to
  qcom_smmu to keep Qualcomm-specific fields out of the generic
  driver.
- iommu/arm-smmu: Restructured arm_smmu_icc_get() error path to
  exit early on success as suggested by Dmitry Baryshkov.
- iommu/arm-smmu: Dropped if (smmu->icc_path) guards from
  icc_enable/disable since icc_set_bw() handles NULL path safely.
- iommu/arm-smmu: Changed WARN_ON() to WARN_ON_ONCE() and
  propagate error code to callers.
- iommu/arm-smmu: Changed ARM_SMMU_ICC_PEAK_BW_HIGH from 1000
  to 1 kBps as a minimal keep-alive vote.
- Link to v2: https://lore.kernel.org/r/20260526-smmu_interconnect_addition-v2-0-2a6d8ca30d63@oss.qualcomm.com

Changes in v2:
- dt-bindings: Cleaned up 'interconnects' property description --
  removed "Optional" prefix and driver implementation details as
  flagged by Krzysztof Kozlowski.
- dt-bindings: Added allOf conditional using 'items' to restrict the
  'interconnects' property to Adreno SMMU nodes only (qcom,adreno-smmu
  with qcom,qcs615-smmu-500, qcom,qcs8300-smmu-500,
  qcom,sa8775p-smmu-500 or qcom,sc7280-smmu-500 compatible), so
  non-Adreno SMMU nodes on the same SoC cannot use this property.
- Added DTS patches for kodiak, lemans, monaco and talos to add
  the GEM_NOC interconnect path for the adreno_smmu node on each
  platform.
- Link to v1: https://lore.kernel.org/all/20260516-smmu_interconnect_addition-v1-0-f889d933f5c1@oss.qualcomm.com/

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
Bibek Kumar Patro (21):
      dt-bindings: iommu: arm,smmu: Document interconnects property
      iommu/arm-smmu: Add interconnect bandwidth voting support
      arm64: dts: qcom: kodiak: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: lemans: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: monaco: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: talos: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8150: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8250: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8350: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sc8180x: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sc8280xp: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8450: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8550: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sm8650: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: hamoa: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: kaanapali: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: glymur: Add HSC_NOC interconnect for adreno SMMU
      arm64: dts: qcom: milos: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: hawi: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: sar2130p: Add GEM_NOC interconnect for adreno SMMU
      arm64: dts: qcom: eliza: Add GEM_NOC interconnect for adreno SMMU

 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 +++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/hamoa.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |  2 +
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |  2 +
 arch/arm64/boot/dts/qcom/kodiak.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |  2 +
 arch/arm64/boot/dts/qcom/milos.dtsi                |  2 +
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sar2130p.dtsi             |  2 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              |  2 +
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi             |  2 +
 arch/arm64/boot/dts/qcom/sm8150.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8250.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8350.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8450.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/sm8650.dtsi               |  2 +
 arch/arm64/boot/dts/qcom/talos.dtsi                |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 50 ++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  4 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 61 ++++++++++++++++++----
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  2 +
 24 files changed, 169 insertions(+), 11 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260516-smmu_interconnect_addition-d9567535e9d7

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

