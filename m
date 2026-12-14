Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260349;
	b=dq9E1vO4OiuwJKtX137Zo7qF2xbp0HkIih0r2AGxqvcCc82TCUba7tf0tn7gQsdI1A4r
	 iasOi5KZqJc4lXw1UNbq7bId9cEmSnUzrblSnGwbTOoZ0MLFm4mMSqXM5A3KR86/LHdP7
	 qlTKgNm5K3hhl1BdrbNFsIxDrXOkKJuAYeBOnETeYkpJIREgJyFv1h4ZOm7tXyHXYC6q2
	 Md0YphCIwBgjrIf7pVyK4Yi2ufw2sxWvzYeyDThr4SsLWYoc0PKiqErFjdpl9wHj3qz87
	 ZtaTmH+5QeXa7jisn2LbnJz7/hcAqSIxGIGSrK51/zj3jfY4LgpBVFkadt0obQUa/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
	b=uOkudJfVawWZ7iOQEOLe8I2okagXj5NPl7TVP6xBsFc8ZlBA+bunjfJWwf8n/OQBX5jI
	 dFD8y682JbyJZ+Nzvc/nC7FhUT2i8+lkCtNzQHcnBafV2ogvdG2NON+grgW9dlYpKbMI2
	 rkgUCWHl8zylVRYMA7h3gHV7CpiBaFZSIBVDFJ1qh31egJBfPmUhYzOTpKVmzBAdmfgNT
	 cmHZvulXpg+etNrqIKHDqClCOHUF2f1bVr51zoAeuH2Debd6DjAKlVQTRO/WkJ0lu43S/
	 cXSzhY2E8LqYmMXXy+ApzpNVSTjLcjs5Sz7QkcFHpCqMBWZ4GY2LbzYZ2htl2HUwbzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdmeFafw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9794D606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9794D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdmeFafw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjq2B1411792
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=; b=gZOnhqAlIzDyqO3i
	qmN1gOXcj+gCUhPnujifealJCuzcRiS6WlCd+ILiqJBz/KgJ5oMI+3ywslpLpst8
	8b2RTgtwKWKaVR0y79Snp3OGrFOUdlXK8joHywEeLZz1SHIXoBYwyP8+c8Rs5zJy
	IpO9qwo4CL9ldSLssOHGC4RoGl2hvxNitrga47zyTBlFtDHS3FLRSvPq/h6/fQkj
	9jwtWm93Yl+RZkrerUmkHoaoGmF5jJRWYubudPNZRumYxzRFdaupoJg+K1YVhOk8
	HhM796fNEvzmkMmQkaWeokX0g8EJ5kiMMLuofaln0o1GAUUGduLDUtL1XGaL151h
	fLdPYA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grt5j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:59:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so4526432a91.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260347; x=1797865147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=CdmeFafwZZm8w2+Egh3Y9UGfetCMtooS17z2oc87NgzqRjdqQ7iZWQKvDfdsnB7RaC
         79qsEIRKiFRLKhh/8XVf0D+3Vo4dTyzJKA0mO4YURrVYxrkGTXDsBbny3XmuViBAt6MM
         +CdjqB5AKstdxTLH1WFEg8RW1M7abcdOw38kY2rjxEqGlqFdbwmk+02IToyzxeI5vMd1
         YxchRPQMauaRTEsIUPrHFCKOHMU9mOLwvwYgekuJNsqz+3T4S/Hx/bkWVl2uCoRmzguj
         EeNVYMFwI0SWF5sdSUFAQUpINvUr1TyLOxjkKVrrNY93SqStu1MNhNUE4HxtfwmlOXWQ
         xkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260347; x=1797865147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=W9kELib+TeS6PsNzI0kBXbIGB3I0ImxRPfUlHEwS1F90RFMk9zXpErQCEpKxVQPAY7
         uisSinhgIxfhIaw/t5Tjvo+bG8ZHHZLiPdrs+P0BFaIV2jDd0I5ZnmrJdUMRc4oYfd3s
         F0YhDRa/KnO7tsDvHit3aXVzY+dRGgw16MPZ9+MMwNrm2kwKdwRoCbMSREluo09HDGrp
         l0InWjsz9Op+boVH37Cs4tWuwK2m7SR1TPBtbV7QVOYGmRnKUJGBmBTYjXvH/UfIWNp4
         N9uCH3tRNb8IcdoKOErGMKnjvApEjAxGlJuryN5sPMKl+RWCOvuBA3MmMLwL/ACQ2LJN
         ebeA==
X-Forwarded-Encrypted: i=1; AL+hErHYYEHWCTjbE90BSFgoifghn7NGRlzhWBRJEi1gjgABaw8T9Opv763P2BjsoHsWEaAHG9YlX0YHc8E/HLXu@vger.kernel.org
X-Gm-Message-State: AB4q+uGg8siEOuBHRHmBtY8eLgVyh4SW/jIhCunOMB3xmm07CFCCoS02
	R/3GtySkTnnNx0LVQnNDC5sMdFSD/zeSCFgDU+rc++MDfvW3hXqEv9n3uDBh5ZE/LG+agR4rw3Q
	i8l8Qg/6zwqDjMyhqbGVD+UNdeVXnmSuj5heJjAUx6E5ohnRcj/CbGLHH7gi9GgKfiKqi
X-Gm-Gg: AZFdTZfPZdy0etb2zHLEG44gceaRdU+96yx+xG996fsyKM5e+IUwq8UPFKqUPfu7DAV
	+hpZjyDMbBG1m9v4Q0EMUzgy2oZC9QglQd5dlQ1HQg7hW1fA7/mb+OWNcSeA+JZsq3qBvF0udqQ
	gx9Z0DCzmMlyLseBUpshsu72teBCmy1yaeVGVZ5frlqtrtw9VqKzBsFd4f8t1NXswnAMrcMr/bF
	OkmfRSVp8Y+a3UNDapF4BKXSQyGQk4WlEA2AGivq3xqgedqo4xg+N/iaUpxFmAMCKj2bs0+w+mZ
	VKrAr92SLun6bJl/Ey8BcATRmSHBIIvcdkxh/G87evPLWw4jUdX4Vx3lJ71xkiSa6kEBmJ9zdPC
	cE1PjgrenljBam39NFNHMA1OzhC6KpACQE63SifycSMzcTym1w9EuYClWyjUFc4Oqf04AEBk946
	whuctcwMXAgHgrE30ikA==
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480804a91.19.1797260347243;
        Mon, 14 Dec 2026 06:59:07 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480750a91.19.1797260346641;
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:34 +0800
Subject: [PATCH v6 6/6] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260237; l=3174;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=nh6GyddSlATafxq4IRZM1X2fNmNER204oAx4kxmBwhw=;
 b=2s0aNqfIYIBR6NlrRSrcoboTSVfHUDJoG1ARoD07FK8I6epBxGRpo7xXoZEKmOPGB290C1J7i
 9+KhyuweLJsDYcrSf3wPB7wUruDZqIcVxyBDrf1Z9YRJj7pM4Q6/Iao
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8EACUgA9luAX
 m0SdYOHlMsdj/Wf6R2pFB03wLRTFSufw/llLpqkhLepAAG1DSTKIHk+mtY5uvgZ6yhc5dHy/I1Y
 ofqUJU8aKOGmStiCCoaQfe497VdsAfJfcvSED5rRZIjKXwa4P1PVx82a2wNsHk3AornvqyZdFc9
 zR33ZbIfMfLAZoP5KnsvCNeXteIiOynYP+Z4QENZnIZZve7Atc4TyHyZgplKg/j0wd9n7hWfWUk
 czKWHYAdGBCf+YK65aIRFUskJEBAVGp1s22Th2Zy2bCG0SGzDEGd2n+hY3RxTsr7oY7UBsy/6Sk
 vHvZMpPVv8FySH5lwqvXIRWHKLvbVf/TaE1QlxbgJ7lce5OHxOto2Xem42uekl63v3kLyUG5tPm
 dgfJUYCJxl7ME3eYlqLBkus6+UG7e3qqm4o3CNp1HxMenN4obhLUtD38WzY+taEnhxS4PclYWMq
 BBUUPRiEb5y9imlHEcA==
X-Proofpoint-GUID: PK7EHXfSVc9uMD7lUXmVfSc7kWf22WVm
X-Proofpoint-ORIG-GUID: PK7EHXfSVc9uMD7lUXmVfSc7kWf22WVm
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b20043c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=SOWVPGG40zWAznzFnVgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX7pLbSA0Lbiqc
 U4uaGOQniimS3QXC1I4ffCn+IoCVxofHwbYDboy6Uv3yMueB4dl1JIMLuN1eG/S33JsK8Z+QrSc
 JIPv6+AXCZ3CoBmHI6FN9gEM+Vba/Co=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

Add an MPAM MSC device node for each L2 cache. Each MSC is nested
directly under its L2 cache node so that the cache node is the MSC's
parent device and its CPU affinity is derived from that cache.

The L2 cache nodes are placed directly under the root node rather than
under their CPU nodes, to allow the MSC register region to be mapped:
CPU nodes do not provide an MMIO address space, so an MSC nested under
a CPU-parented cache node cannot be mapped.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 72 ++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..c57edbec4932 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -29,12 +29,6 @@ cpu0: cpu@0 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
-
-			l2_0: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu1: cpu@100 {
@@ -101,12 +95,6 @@ cpu6: cpu@10000 {
 			enable-method = "psci";
 			next-level-cache = <&l2_10000>;
 			#cooling-cells = <2>;
-
-			l2_10000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu7: cpu@10100 {
@@ -173,12 +161,6 @@ cpu12: cpu@20000 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_20000>;
 			#cooling-cells = <2>;
-
-			l2_20000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu13: cpu@20100 {
@@ -348,6 +330,60 @@ domain_ss3: domain-sleep-0 {
 		};
 	};
 
+	l2_0: cache@19870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x19870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x19870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_10000: cache@1a870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1a870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1a870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_20000: cache@1b870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1b870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1b870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
 	firmware: firmware {
 		scm {
 			compatible = "qcom,scm-nord",

-- 
2.34.1

