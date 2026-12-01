Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139135;
	b=RrrGwrdmPGVAGi2ty0iSua0NvrOgBnK8au7tUUfCl1UF4G7Zv310LZFu47dw4KtkfVX2
	 Yj7rCAWLxa9LgB5dL8PtcBK/EnYpFxDM5AYkzRA8O/e3TH35NVlDu1wOPKF/6t5MnFrub
	 9C8+Gb8y72CUWO3+KYkubHulBIsjZLygPvLcg3uI6i/ayOhoMIi97CoaiXwt8K+MFdkFL
	 xbEF5zdlS/wCyipO+dduScFC7HXKmiCLDK4PhrJDsgCTExfD/Jp/Qk0PzyrnZ6KcVZiTy
	 uCncTD51M3EQd/Z2OlhjBr3m6CC9DPnAfPsTJ5C5r3B+ZfhXl/iXQpYj5W7U7S3GCwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=;
	b=kGb1LfphxXNK3lt66P7IqUmabVLPedogkFGIMmOlU5APdCpjVccDpXDMRkkkvE8mJwd1
	 uThrRj8/ypVQQrt8p4wO+Gayx5BeUTENitc6+cGe6umfV5JZjdVDVwk2fDbzP4Sn9F1bw
	 dCOlbgd7kLzjoIqgwx9UMTSHzbQZEnLt1F5ZD2gW+OyRtXntM+BC4KyPQaPuW4/NNl1Rf
	 DqYGz+KXvzFOZlZYNYJ2LFX8euNUPxfPPYjQAPI5bpZ0qQ3AEqnxf2c/YMRzIaI+JnoS3
	 DOsJXCFSs7OzA1Mc9gAd6uItmcnsNdJcsB5J5XJR5fyqpMF8REhYAlFL8DKm//iWqHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7dtzCRq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuHBi+t4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA3B606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l7dtzCRq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuHBi+t4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7EPm2931590
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=; b=l7dtzCRqNgXHWxoF
	4hNqfRvnKeXPVDVJrOWsEoblyvBXYi+u5jqje8wo+vLdcfvD0ojBGrFErHE0WwZ+
	QmGUubPZO5o4mjUkWoNGJmMwrC0Dcior9i1VKp+D7/71+YZ3nqI3Z0x7bpF35J1z
	TnxO+/zGTge0ddHpWzV73dcq34jTyZCSEiY1dS024Wsr7d/f2aB+HSAssGl6SJcG
	WcELvNf+BeTOzDIX5OnsAIgVVUX9ACC/NB/QhmHYNaSfgm15okSj0J/UhE056LGE
	3+zp+26LVSxvICG67cjWPRV119/U2ZxOKtYuh4KDfOymYSxlz4Vj3y0NIahMLU3L
	LRaRvg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb6319u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12915501eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139134; x=1796743934; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=;
        b=WuHBi+t4QG7VCVxWsEnFROrQsBgi1Hxt8cvHXkxfmV8jUvID+c4f3xsrOkM8NEGqsW
         RwwytyjLpejIYrGCVVd/eyH/FgKc/4Chl4yn12hokGSetbFiazEIBW0z7/nufhifLops
         C4gCchtz7vIjSWc/Htvm6BIG2Jbks6C7ERFTNTDojXdlyuIhpdqYAp9SWWgaWPyNifz5
         5n5K+p6JbrPwyjKlADzqtFv26ZJWY0UTCImWIaWntokhuSjQTl1h81GHUZ8llAR2NAF6
         WtvLiApiu/UDnPI4/2A6/FLjWLpAjVlKpKgVZOC/dBVKxKkoLrhKvIDNM+aod9JPVIae
         E+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139134; x=1796743934;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2+g7kL3xKmlqvPXmJRacZqOIcB3wvmTRiaY0M3rL7KQ=;
        b=c3psjp+8BaXi0N5a0aIjMgJYFJvv8BBzrseTlrb3ohB5SUVrZkZxOY5bdzHfnQCv7t
         3y1MdpK1+5m+rYe5ODzpaZibAhiOGjhr7b9Hu3UhGHzgUHGmyJuiziw9aizdRDGGHfDj
         wcmdv/AF1guadaq28HFhqEsv2GMlMEnrZoMiAx3JU16EnfRVCsGPO7EmgpszSUv/eVu7
         H+v4FBSocBVy2WlLeZHUoLDB65G7LGlWXEX20qINmhG6WIclky60xysad5doQR0tYki6
         uUb5Rg5TtTnQH/uFqRTGljpkOXV8e9gN9Kn7pbwRiRoDj9TFW//ZXWi7775t03nubfaV
         UGcQ==
X-Forwarded-Encrypted: i=1; AL+hErEIu1flApfJ2Oaj9yzRn8XTtAEGfcDTdcNzxBgF7I0Upl1rjHOBFPEOZOoIRNmxioryKHpfOx3W7onCLYKX@vger.kernel.org
X-Gm-Message-State: APuU4Z/8zP5E2GUCJdBWWra4l8D7xYOtL5NVh6OuQIfnDmwoB2z+LtBb
	d9iBcmlNwt0ZsCqzR49Mnu7gcR3iMIdC/f7FobdXKvfUeeYxqRTqsw+lESiCvvNXHlZWiJFxQ53
	Fuq52iTsz0UvxGeSjESOLAYjlH3TZPgMszed1my7QExJqwIuVElxRpzks3YHYQk5CDLeh
X-Gm-Gg: AZFdTZeJQJLT5m8Akhz3XyUwYUaFZJnedq8fx3RUbTIFrttEHdiCvS10VzVbHmJzk32
	YJYNwJ6hEtuRmFb9ZliJFMefQVAbmC77MbKvWJ2vnyppYN4dOr8BD69g+zV9W8gLFDedwNa1u/e
	fsnopgqQxXPHyMG9kDHlgv9Fleqn+XECo2kctImvIFEKqUuqPdHZc3BVzdV2L5TFSilnO2exF4E
	cyKxR8ReS2EyDH/+DZZG7an9mJgnLNN4yGtYiHOTkO63P+nkOWnYNaa+IwZ50XZI+CAoY9BFEhb
	mbV+sg95cla6W4v1JUfJm5N+hQXmsbqUG3M7MJgOymfUlxJV3qM6IL0l5UeU47BLJr/hiAhUZWG
	8cbpSQJWgXWSJGl4q0T3MHoKxazwRb8Kn3H5JZizW6c6tH+/yBIIHAOQVJSuow8KT7z54yAjS48
	++/c8o
X-Received: by 2002:a05:7301:714:b0:386:ff69:eb0a with SMTP id 5a478bee46e88-386ff69ef8bmr9942018eec.34.1796139132510;
        Tue, 01 Dec 2026 07:32:12 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:386:ff69:eb0a with SMTP id 5a478bee46e88-386ff69ef8bmr9941890eec.34.1796139129473;
        Tue, 01 Dec 2026 07:32:09 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:08 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:32 +0530
Subject: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth voting
 support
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
Message-Id: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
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
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=12525;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=adCwqiptJjNZs/laYZ5Jf08uJM2mSCznAtEFpu8vmNI=;
 b=Q/p7tKVfvs43yf02oya8bbAWjjuuYHLR/ZUMee469pHfM/ZSNPkkKGhK38N76Ib8apmi4V0r8
 Le61bWsXeKkCKHNSc4Bqa06FAlmJnI1DMq16DzCQkt2PqFW+1I/24Jb
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4A4V4PTrz+F2
 REcZBepj61bS93A4VYBjzFC7L/esPRhJKCn0FM7QlVg4kH6fueoc4q3hYvwhez5UIxoUL8M3s7z
 PRF3FimQEURDiXWRmrRIvREqug9qB04=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX06xxQ5p+PT78
 UH96T9D9Woolgi4UoQHmsQEZO3qBkth1ks9cx/Kjg/qnxfi9Btv9G06uBdB9VUQdqsuUQmhQR77
 aUROZYR2q6uKNoQW1MYVJxutnm+ejIPjo7D+AjUG4+3S0cFoyksQ4HoAR3/vzgZvONYfSiLA9tS
 FGbcCqA8BUtihqxYjgrOXXsSo3fbDvEi4MobJtZY1uFZ+Kjez2rkKbGgrAfpQ1IbeVlO7/lcNmy
 GdxUe+0LWPuqpekRtanVT6cDo4wyLFnXe7cCDCTS0tXmoMAiDfD1CgZoEvzuVsf9U9kZgR71W3E
 OwlsLdowr9znfJuBJwMYAk2qElH8bnaexOlHxO5QDLRrfftY8z2CptVkvIiOcK8ln1GkiPoTfps
 B2nxCNIGiIUQPfDiy3D6PbkP0znvgbz4fzfzgghfq+YXYyueNle0KiFCdzhEkmWH4Y8S6YfW6q1
 6Yuv/Vf7VM6z0y5fyrQ==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee87e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XHcSWrAp5dBF00xDRBcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: sEkoYhgkLHBYquDnkxxs8QK9oRXfdeF9
X-Proofpoint-GUID: sEkoYhgkLHBYquDnkxxs8QK9oRXfdeF9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Qualcomm SoCs using the ARM MMU-500 as the adreno SMMU, the GPU TCU
sits on GEM_NOC as an independent AXI master and requires an active
interconnect bandwidth vote for its registers to be accessible. While
other clients typically satisfy this requirement implicitly, certain
corner cases (e.g. during sleep/wakeup transitions) can leave the SMMU
without a vote, causing intermittent register access failures.

Add support for an optional interconnect path to the arm-smmu
driver and vote for bandwidth while the SMMU is active. The path
is acquired from DT if present and ignored otherwise.

The bandwidth vote is enabled before accessing SMMU registers
during probe and runtime resume, and released during runtime
suspend and on error paths.

Generally, from an architectural perspective, GEM_NOC and DDR are
expected to have an active vote whenever the adreno_smmu block is
powered on. In most common use cases, this requirement is implicitly
satisfied because other GPU-related clients (for example, the GMU
device) already hold a GEM_NOC vote when adreno_smmu is enabled.

However, there are certain corner cases, such as during sleep/wakeup
transitions, where the GEM_NOC vote can be removed before adreno_smmu
is powered down. If adreno_smmu is then accessed while the interconnect
vote is missing, it can lead to the observed failures. Because of the
precise ordering involved, this scenario is difficult to reproduce
consistently. Additionally, GDSC power state transitions in adreno use
cases can independently drop the interconnect vote, further contributing
to this race.

The design difference between QSMMU (SMMU-v2) and SMMU-500 explains
why an explicit ICC vote is needed only for the latter:

QSMMU (SMMU-v2) — SM6250 / SDM845 era: The TCU is NOT a separate
hardware master. It is integrated INSIDE the SMMU-v2 block itself.

  GPU SS
  +----------------------------------+
  |  QSMMU (SMMU-v2 @ 0x5040000)     |
  |  +----------------------------+  |
  |  |  TCU (integrated, no       |  |
  |  |  separate AXI master port) |  |
  |  +------------+---------------+  |
  |               | page table walk  |
  |               | issued on same   |
  |               | AXI port as GPU  |
  +---------------+------------------+
                  |
                  |  qxm_gpu0 / qxm_gpu1
                  |  (GPU data + TCU walks share same NOC master)
                  v
             GEM_NOC -> LLCC -> MC -> DDR

On SMMU-v2 platforms the TCU never needs an independent vote because
it physically cannot be active without the GPU data path also being
active.

SMMU-500 — SM8150+ / SA8775P / SC7280 etc.: The TCU is a SEPARATE
hardware block with its OWN AXI master.

  GPU SS
  +----------------------------------+
  |  +-------------+  +-----------+  |
  |  |  GPU Core   |  | GPU TCU   |  |  <- distinct HW block
  |  |  (rendering)|  |  + DVM    |  |
  |  +------+------+  +-----+-----+  |
  +---------+---------------+--------+
            |               |
     qnm_gpu0/1        alm_gpu_tcu    <- separate NOC master port
            |               |
            +-------+-------+
                    v
               GEM_NOC -> LLCC -> MC -> DDR

On SMMU-500 the TCU has its own master port — it can be active (e.g.
page table walks during wakeup) while the GPU data path is idle,
leaving GEM_NOC without any other voter. Hence the explicit
MASTER_GPU_TCU -> SLAVE_EBI1 vote is required.

Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 50 ++++++++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  4 ++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 61 ++++++++++++++++++++++++------
 drivers/iommu/arm/arm-smmu/arm-smmu.h      |  2 +
 4 files changed, 106 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..eee20811eede 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -6,6 +6,7 @@
 #include <linux/acpi.h>
 #include <linux/adreno-smmu-priv.h>
 #include <linux/delay.h>
+#include <linux/interconnect.h>
 #include <linux/of_device.h>
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/platform_device.h>
@@ -608,6 +609,45 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
+	int err;
+
+	qsmmu->icc_path = devm_of_icc_get(smmu->dev, NULL);
+	if (!IS_ERR(qsmmu->icc_path))
+		return 0;
+
+	err = PTR_ERR(qsmmu->icc_path);
+
+	if (err == -ENODEV) {
+		qsmmu->icc_path = NULL;
+		return 0;
+	}
+	return dev_err_probe(smmu->dev, err,
+			     "failed to get interconnect path\n");
+}
+
+static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
+	int ret;
+
+	ret = icc_set_bw(qsmmu->icc_path, 0, 1);
+	WARN_ON_ONCE(ret);
+	return ret;
+}
+
+static int qcom_adreno_smmu_runtime_suspend(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
+	int ret;
+
+	ret = icc_set_bw(qsmmu->icc_path, 0, 0);
+	WARN_ON_ONCE(ret);
+	return ret;
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_adreno_smmu_runtime_resume,
+	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -668,6 +710,7 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 	const struct device_node *np = smmu->dev->of_node;
 	const struct arm_smmu_impl *impl;
 	struct qcom_smmu *qsmmu;
+	int ret;
 
 	if (!data)
 		return ERR_PTR(-EINVAL);
@@ -692,6 +735,12 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 	qsmmu->smmu.impl = impl;
 	qsmmu->data = data;
 
+	if (data->icc_init) {
+		ret = data->icc_init(&qsmmu->smmu);
+		if (ret)
+			return ERR_PTR(ret);
+	}
+
 	return &qsmmu->smmu;
 }
 
@@ -734,6 +783,7 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.adreno_impl = &qcom_adreno_smmu_500_impl,
 	.cfg = &qcom_smmu_impl0_cfg,
 	.client_match = qcom_smmu_actlr_client_of_match,
+	.icc_init = qcom_adreno_smmu_icc_init,
 };
 
 /*
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 8addd453f5f1..12c3eda780dc 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -6,12 +6,15 @@
 #ifndef _ARM_SMMU_QCOM_H
 #define _ARM_SMMU_QCOM_H
 
+struct icc_path;
+
 struct qcom_smmu {
 	struct arm_smmu_device smmu;
 	const struct qcom_smmu_match_data *data;
 	bool bypass_quirk;
 	u8 bypass_cbndx;
 	u32 stall_enabled;
+	struct icc_path *icc_path;
 };
 
 enum qcom_smmu_impl_reg_offset {
@@ -29,6 +32,7 @@ struct qcom_smmu_match_data {
 	const struct arm_smmu_impl *impl;
 	const struct arm_smmu_impl *adreno_impl;
 	const struct of_device_id * const client_match;
+	int (*icc_init)(struct arm_smmu_device *smmu);
 };
 
 irqreturn_t qcom_smmu_context_fault(int irq, void *dev);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 798ab2ed5369..4d365c16bb26 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -2180,16 +2180,25 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	if (smmu->impl && smmu->impl->runtime_resume) {
+		err = smmu->impl->runtime_resume(smmu);
+		if (err) {
+			clk_bulk_disable_unprepare(smmu->num_clks, smmu->clks);
+			return err;
+		}
+	}
+
 	err = arm_smmu_device_cfg_probe(smmu);
 	if (err)
-		return err;
+		goto err_impl_suspend;
 
 	if (smmu->version == ARM_SMMU_V2) {
 		if (smmu->num_context_banks > smmu->num_context_irqs) {
 			dev_err(dev,
 			      "found only %d context irq(s) but %d required\n",
 			      smmu->num_context_irqs, smmu->num_context_banks);
-			return -ENODEV;
+			err = -ENODEV;
+			goto err_impl_suspend;
 		}
 
 		/* Ignore superfluous interrupts */
@@ -2204,13 +2213,15 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	for (i = 0; i < global_irqs; i++) {
 		int irq = platform_get_irq(pdev, i);
 
-		if (irq < 0)
-			return irq;
+		if (irq < 0) {
+			err = irq;
+			goto err_impl_suspend;
+		}
 
 		err = devm_request_irq(dev, irq, global_fault, IRQF_SHARED,
 				       "arm-smmu global fault", smmu);
 		if (err)
-			return err;
+			goto err_impl_suspend;
 	}
 
 	platform_set_drvdata(pdev, smmu);
@@ -2223,14 +2234,17 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 
 	err = iommu_device_sysfs_add(&smmu->iommu, smmu->dev, NULL,
 				     "smmu.%pa", &smmu->ioaddr);
-	if (err)
-		return dev_err_probe(dev, err, "Failed to register iommu in sysfs\n");
+	if (err) {
+		dev_err_probe(dev, err, "Failed to register iommu in sysfs\n");
+		goto err_impl_suspend;
+	}
 
 	err = iommu_device_register(&smmu->iommu, &arm_smmu_ops,
 				    using_legacy_binding ? NULL : dev);
 	if (err) {
 		iommu_device_sysfs_remove(&smmu->iommu);
-		return dev_err_probe(dev, err, "Failed to register iommu\n");
+		dev_err_probe(dev, err, "Failed to register iommu\n");
+		goto err_impl_suspend;
 	}
 
 	/*
@@ -2246,6 +2260,12 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	}
 
 	return 0;
+
+err_impl_suspend:
+	if (smmu->impl && smmu->impl->runtime_suspend)
+		smmu->impl->runtime_suspend(smmu);
+	clk_bulk_disable_unprepare(smmu->num_clks, smmu->clks);
+	return err;
 }
 
 static void arm_smmu_device_shutdown(struct platform_device *pdev)
@@ -2260,10 +2280,13 @@ static void arm_smmu_device_shutdown(struct platform_device *pdev)
 	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sCR0, ARM_SMMU_sCR0_CLIENTPD);
 	arm_smmu_rpm_put(smmu);
 
-	if (pm_runtime_enabled(smmu->dev))
+	if (pm_runtime_enabled(smmu->dev)) {
 		pm_runtime_force_suspend(smmu->dev);
-	else
+	} else {
+		if (smmu->impl && smmu->impl->runtime_suspend)
+			smmu->impl->runtime_suspend(smmu);
 		clk_bulk_disable(smmu->num_clks, smmu->clks);
+	}
 
 	clk_bulk_unprepare(smmu->num_clks, smmu->clks);
 }
@@ -2283,9 +2306,18 @@ static int __maybe_unused arm_smmu_runtime_resume(struct device *dev)
 	struct arm_smmu_device *smmu = dev_get_drvdata(dev);
 	int ret;
 
+	if (smmu->impl && smmu->impl->runtime_resume) {
+		ret = smmu->impl->runtime_resume(smmu);
+		if (ret)
+			return ret;
+	}
+
 	ret = clk_bulk_enable(smmu->num_clks, smmu->clks);
-	if (ret)
+	if (ret) {
+		if (smmu->impl && smmu->impl->runtime_suspend)
+			smmu->impl->runtime_suspend(smmu);
 		return ret;
+	}
 
 	arm_smmu_device_reset(smmu);
 
@@ -2295,6 +2327,13 @@ static int __maybe_unused arm_smmu_runtime_resume(struct device *dev)
 static int __maybe_unused arm_smmu_runtime_suspend(struct device *dev)
 {
 	struct arm_smmu_device *smmu = dev_get_drvdata(dev);
+	int ret;
+
+	if (smmu->impl && smmu->impl->runtime_suspend) {
+		ret = smmu->impl->runtime_suspend(smmu);
+		if (ret)
+			return ret;
+	}
 
 	clk_bulk_disable(smmu->num_clks, smmu->clks);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index 26d2e33cd328..ed08f86cf99d 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -455,6 +455,8 @@ struct arm_smmu_impl {
 	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
 	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
 	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
+	int (*runtime_resume)(struct arm_smmu_device *smmu);
+	int (*runtime_suspend)(struct arm_smmu_device *smmu);
 };
 
 #define INVALID_SMENDX			-1

-- 
2.34.1

