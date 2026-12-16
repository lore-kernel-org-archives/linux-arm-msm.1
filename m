Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427878;
	b=pL5O+P2kWzzT1wCnA7Kxd8vHR4WGzdvibL/WIRIP7no1PDc2mv9IGK/JxOutc28pNo5U
	 8W9klEm2rz4fq1bIFyVYMTy7RjL5nQfMBz7FO2GQ8kKFO2ayrXWD6BfDYp6QFxKS+QWui
	 pt0JzYeYNw6qXEK2LJSu6RdgvnqGkUG6O2twXAreerlrNuJ+q6mTuYb7LzhMiwoYOHZA1
	 s5ar8SsGy0tsgPHX6CR0zwbUPCoqmF9FAX9lp2EdID4xMTpPr8iVIQdYLNjdASQBNDlr7
	 Drnr6HxVYBA1fBaXIeju151eeiEZ/edhoMFMRMCNdvevQ29smsxo/m0l70z9HBUV7tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427878;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
	b=zByESDse2atDXLjf3tSlE7xp0WsfRirU9Zeflt0W9qGLXhIBn4VXHbSTh5inqDJ55iej
	 WaXclTC8NmmkllbiXYiTbf4PyLNnoNdM4fN38nrA+BceB/LG8u+Xzqs1ey07n7NJbgwQf
	 JQwmaHuU0LVKJF6Ac0lkkXwaAcjgRB8Af113YWeM8/S86ZdBe+1Sd9q128lKDUXzBY/CN
	 U91NI9XTXhKLoELceK7VFlhm0KYjtdeoScC1AJqKTafBarHjlzNPTZ9wOV/tiqN1BfZFV
	 FfM7epVbr3MSvj6lYHyWe8hd+WesxFz3GsBsavPG9nUFOctZAaHQ4ADv5TMR2zh3ZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ak+OSynf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPAtybdU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305BE60A2603
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305BE60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ak+OSynf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPAtybdU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbRef1405619
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=; b=ak+OSynfsgr4UQCb
	+u7wdkadriXQQGHR7hT+fn3AKUZkr+05QdAKu93kOEPadDKKGPCAi/yXn8NLBo/k
	cH7VaL/KnC57dyjG1M8O3l/sx04kYoMs/W1rPxGy5Hef4F9s9RCXqQ+P4dV+PUVk
	Rz6Cq+vTAImevlr/ehEgOyQi79ICIL3D4nmCeRbVfibB379iPiFpgSPBqT2Bn9DN
	bVv37T+gwSwFgC2M6blklFAOorMEgy+GTYhqXxOxOZL8d7tJVNOvm71eaknnDPx1
	r52UZYw/xS2huZ1oIhy2pypNKAnPnRrSeiqPil14CJmMflCho/TR8WaZqAZu062Y
	8SkEOA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5bx7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so2027959a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:31:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427875; x=1798032675; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=QPAtybdUU2gPJvwFhC4X5gA7z9xT9/owoiEBZ9vyMk5zZwdymUS2pCjtEuAdaJEUbu
         hhNUJA3P9LN0Wvb+MLDwn/8hFMGRupTkCgLrP1Tm/Z0ccQ4YZc/kETrcQeVlllBkxFZO
         PjBI9hqYKlpkCHacB63EEhIJqqcLqOnEmS3juZ322RMsKwvjtdnOOQj2YGUeCI1JHZck
         nSE5G+6y9A2n/DbP9LZp66wpvlqgMpJ9PGOBNHaxgJS+8R8MAcvOEAjKeJQvy2eEOOb4
         Tqa9o2yXwdRIxJ8IlMSvZVVTINtQRGF6cY58TIP+qD9Yli5Ntx0ySCNBvcHJDNebR2D/
         glYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427875; x=1798032675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=462V3BlGeX5Kq48CMiYm4W7PTTJL2hWtQsriY9AX4Bw=;
        b=2oBtvtEwwGIwcBY3grENLHIyjMTtsahrLF3kWzeiOjTftXFmN+N3I3pjJF/SbcY9uD
         B8b7EP+YoHme6kZK9WfJcsCDi1UG8zBsrKr/hyYHSmLAxX/xIj4Gc9NE4oIAs4TucF/X
         kGsQVquSdmhExOt10KNDSXs2xPSoM0GBCpZ8MDNNGKIw2RyrZgkFekXq52m88K3u4cco
         lytMfnv2KV6ymD6UuLpYM9MJYTECNFGLrIP4C5OurXieM5ZvW+bn3ucoRsHgyaCs69fQ
         anWYQYMaK/e0pk09U1aeSyNtzxrfx6MVOPVKdt6fq3sF8rEnWldoYXb0DHmpGOu4XoZc
         6DGw==
X-Gm-Message-State: AB4q+uFQUgsp2LUX3yhiJtCLKX6AhaOQHR/wEa29Hne6qxLLgOph+3dT
	OJhpO/tRP0uu+Hs6EueeBETc1Y9VoXiB3RPYpW4yOsdvNiZrPoekA3UBo9weE6MkQl4wGggKI3e
	eRGfm0SrBqBkzZKGR9eu05x4p743lEr/zpx5qxAR/ZsLip+NggCTf/RxE8aS9s3E+R/pRIYl9LI
	h8
X-Gm-Gg: AZFdTZefoB2SwjpzMH63oPyG1R2W/hN+lzHhdN/RltrB/SHV3xaKbtDccKEZhLuFNt0
	A8BCQf94W9q+4BSu69Ltgco0KPfkv6ccY5EL2l0tWsS+vDZAoNp83nqyrsKmJ1LHPs2kRNMb273
	mz7hDLrmFmVmri68a5ufa5ZR+WHjtoQBzrMQTDlRjHUGOTJNLhs/z/V42sHDtr3Te1aRtR9L4xd
	4Er4GQ8zSjQ/w6406DlBgPfSYMTOlHTMgAlNGTMoMVv3JeZtlXwXCSvKME3uW6FVzwi/oQ7Hvs0
	ojg8D0GO4VtGHgKRPhK588wUeO5zC91sg+6LBuNQugn4Jcu+FK7g/1vLQj/IHiA+DxSg9g5O1n0
	377nT8+NXgrRICTIskgrFEi3kMd2bpJ8ET6SHXn06WKmV+UYB8+hJD5mqNlj57rYaVXLbVkVkMy
	bqk1M65oVTtnriC2UjlCQ=
X-Received: by 2002:a17:90a:bc84:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b94ca46540mr1338532a91.59.1797427874309;
        Wed, 16 Dec 2026 05:31:14 -0800 (PST)
X-Received: by 2002:a17:90a:bc84:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b94ca46540mr1338477a91.59.1797427873486;
        Wed, 16 Dec 2026 05:31:13 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:31:13 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:00:46 +0530
Subject: [PATCH v7 3/3] arm64: dts: qcom: glymur: Add SPEL node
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
Message-Id: <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=1404;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=o5c6aNZGog/aO11+ekr9N4Xp3NVBr44m3ufnXA85N8w=;
 b=DSmW6xJfAZ9/iAIpQXwGkZgAXShK8vgN1d3Gdn2zFZvROxcuWmDmSlhJN+JS/IKpfwkvPysfJ
 jYk5vBRZJbuAuKv/bZNZ9bLHnAhitncfwWAggH9+lexvY4ii/GNu6dS
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX+Y3jVWluNz4J
 lt+OvUm7pnF66fL4727a5u2MjL5ouEuXLtRJ32qQVWUN/aglEbp4vF9HDmHGa0OKk1payYoTKAp
 kq53NyIFU1iU9/AiCmibWGeTjeVQx7g=
X-Proofpoint-GUID: 9KBflYjNhl3Av25oMyss_lvZ1fp-a8tp
X-Proofpoint-ORIG-GUID: 9KBflYjNhl3Av25oMyss_lvZ1fp-a8tp
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2292a3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=FqZ5f7u2PA-rt58npOUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfXySbuOaMNeJuc
 GV+8duUG8cCeTlmBtmakOHTRjervI2zx17/+p+mpKT9qnaJrJPF8zlQutmSdE5uB+AiceREJbyq
 v9/1zSBR92AIrw1Mi9PZzdek9yS1fgzl39VQYLsVfN+ESZ3vKpDGPW9pvVSZvrpJdmT5J0huglW
 4B/AYM9gxVXBZx6OjrzfPDDU5sEZfFC7mlpJjQZZIFyESXYWHs/i09ylSlRPY0/0O/RlCn2PPgE
 KAbnCABuHKGkyemyAqDVtFiQBHxFaQMrE0rd3wpjMn7acMXP8kf7we6+72H+DlcHgHGuXUtsBLh
 MsnGBd+8KlPSce6qOus/kuXpNr9iumJUHsTk+oirSNL6ObYvJLKhoFC/uLTibQAIxhQA8gioU3s
 3Y7qt/HKClWDLwsd6jP/kPcnf6lelaSBJg8YqdaBltN9JnfzzjcHl+2DFzbIR6b1Z+OlXOJ+Kqq
 Gwa7hOyCxhQ8sYA/sow==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
based power monitoring and limiting capabilities for various power
domains including System, SoC, CPU clusters, GPU, and various other
subsystems for glymur.

Add the power-limits node so the qcom_spel driver can bind to it via
the qcom,glymur-spel compatible.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 9cb7506656fb..a4dfa01e55f0 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
 			};
 		};
 
+		power-limits@ef3b000 {
+			compatible = "qcom,glymur-spel";
+			reg = <0x0 0x0ef3b000 0x0 0x1000>,
+			      <0x0 0x0ef3d000 0x0 0x1000>,
+			      <0x0 0x0ef3e000 0x0 0x1000>;
+			reg-names = "config",
+				    "constraints",
+				    "nodes";
+		};
+
 		tlmm: pinctrl@f100000 {
 			compatible = "qcom,glymur-tlmm";
 			reg = <0x0 0x0f100000 0x0 0xf00000>;

-- 
2.43.0

