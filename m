Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341681;
	b=QWs4S8nZuZxsrlfPJpOi2QPEpZByYtjsGDWuqJR5dSloUmalZ2j/AQLnfmWB4ZIbLWIG
	 MTP0HMZyZvWXfQWhsTjnqwZoUtI4TUPskU0ZWcSVJ8DyrrsCs5TNEYKBi16N+T9rH/h5u
	 HT4XdmR7rFlJSXNzYFjjv85dWyTvH4v1DfJFKw+lqfyMVOIFOxe6tsEml1gE66eKxb/6U
	 kCnvsmOebIToc1E3aauzf62P/Z9vQTHOhGNMlAzMSMN8oJVHxWXpMJM5Uhf7EscrWlrEU
	 njC6OB27MDG9j4Rp1C3pQRreJOYacZgXWt6cZhnL8GckIjuRmevrlCtS9Q05h2D/9yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
	b=sjrH9n8SHZVxnesi9NL+Fvk61LIQwlvIDiBE8NKinWHSI8et/hzR3EUNyA/DDi64fduV
	 NCEzUqJUWywOFM1ydu1f2ehBMUNPVkjqRLNe2xB55s2NXSki8EcLxTKPZEfQJtoQsyAFI
	 DSckdA+wRmMYZ5x6e+e9TE/nGzyvvZNtbGgWrvBKK9IpLJjkkpeyXP39lbQvB8DnIOc95
	 y5lrlIikbM0N7hFlttwTCWTJ/XEfT8SQy80FxmxhQCGdATxIMC99tfZpjWVHgnTTIZ6xi
	 /buysXi+3hVmlLdx4+8VVLo11S1oD1f+kX4xOcWWfxhOAm21f1Jyvp9xzjoD8AB4LKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19480606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19480606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlRpKUm9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bhg4090807
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=; b=Xi9vAsMgnq56dJJ3
	1tUmY0Pj79gcJPUFCyu4reeXcgOPYaOId5OCrUbYFuW4uqm8Yq+Ohq1p8OPTHt2Z
	+8WK0VmXPGKYeY5QhWUghNqJRRkm4zwFRbrTV/CJNdQOnMopLaKq5qYTxog+76uw
	qjZUtWNwfKN7JdZRBbCk07X+pTBjNyDJbAVbv4VCZpUJ7nRh8p0VyexkKhEiGgNH
	92itj6KY3RUzR3Zuone99mwQqupV49h14OLnPhmI+PVUVRtxtaPwF9GLD0liZLsr
	KhsKz+gS3OucJilP43a4/nVI0keftOpvbnjb+cKDA+KYRUaJtkLZ5Y42IBRQ3c1a
	J63JVg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbkw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:34:40 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e009724a28so938912b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341679; x=1797946479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=VlRpKUm9j9J/pijF05euuQmV71MRyxKyvgqNuOZX5cKs3Nuz3HMvoXXbW7jc6wn8eg
         JWEE8z8Lqjdnty95ZBaNrYDs8s/jeFNaa0E/BrI0/K3n4+QNTpxLNh1oiwVxs5hV/Mka
         MZJUGMN+HL7w9fI+rGFN593699gz4tzawPViNYy626ZEbLYrttg9W4X5mCHc0d8RNlqc
         VDhHpXRf1XJGfuUyyJJYviG7d9N+lt3G+gPAQ9AuiV5AgAG0+XWC4hAMCh/AVLh/cos+
         4WXLy+bF6FqCrtXiD5GgeDUUASi6dVfW8ZbNFdobjM/Yxvx5hdFiwdns18cKmSWiNkbT
         FRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341679; x=1797946479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
        b=ac7KhCkCvv2Qm3HBb8bFAy3LP8VxQmJ92BFQOCzZCZquXdfM3Pn2q517hunzee9ghA
         ggMb5vZikpi1f7rWCMNa/IFD/DnpVsF0lfK6jU7Y7wuoNqsve7L5GKUkEsvAVwA1suWL
         uMUpMN1ppkR7Ft5mrwEs3PZmqRMk6t2c+XcSZ9zbz/FLHyvtVu4QSpbBtXd+WOEkziCc
         CuyPfMKpRNHu4rZStd/dV6TLyGj6Rp2Eql94NEXEypV1xNa2X8WLe1PsHSmNUAQ4f+mn
         dVUiIz57stM96JFpm/vAoR6gVQkDkpWg58kxPQOsxtna1WxxStIe8RkFN9WJFIarU43L
         bfeg==
X-Gm-Message-State: AB4q+uFBGmP3xMonyw/S/61gVTqiMl8PEj4ZXBcgNc/0nf4BDfRTC5xc
	MtEI7oucXCKWv4q14Cpf2FwFuHcKMXJCaSLG0cKqiIyTFzvqkce05Bjaf+9sd3LMHrpKto0rcEG
	xWD9ilbLjbFzSGVpZlCUbkh1s4NoVggBdDqGfdx+kEf52HxddEq6bfWpEriOzP9tXXcH3
X-Gm-Gg: AZFdTZfjpUr9NWVdpW12JIsMHjQn7eikkGXBEQysUCml38UWu6cJqNeTwDFMuiQ60pi
	h7rzgULl8aumVPN/BCoUfwqJf5B0aAy9PhIZ4HbNyAZRxYEzUget9UMDmYg+pxRpQW6585AQSmm
	6Fp7AdE3hANhRuCDgIWTk6r2PFgPY9VgccQFYRm/6MW7H2oPujpe3n8YeHin3jPjejq4LDz7dsq
	ewhWTc/b/VYJFaBsqxFp6AgMkxtPR3HIXC7N/afoST+BZh1mFDbX6kEekvALjKTN5O03/iVBKaX
	Z/bxn7CIEqoLpkoCdsqGoJq+HNJzQUEabkv/v29ckh/2VF8aRVPSNJ1NlYNbIUG27BA3KSTG2EU
	LXKE9dSTsMXqUAoOvOCi8biANB/i2LDYsqKedvsaVfxdXHEmIg4eZ8yrzXjGLhQIto0SyVV7lIA
	==
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400660b3a.49.1797341679162;
        Tue, 15 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id d2e1a72fcca58-8e9ea5d5d55mr7400616b3a.49.1797341678635;
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:38 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:39 +0530
Subject: [PATCH v2 14/17] arm64: dts: qcom: hawi-mtp: Enable GPU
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
Message-Id: <20261215-hawi-gpu-v2-14-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=743;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tzh3D1027NZkp4yeoEafsHS+TOZ8hHGfKIK0HPuXWSg=;
 b=bNqK/NBjRRtY3EayWWOrINTPg0Y2UNKMq7H3hrqyI2auCXj2b2R4yEE7cSm7q815RdfuMFpFj
 fHMCsHV/NI4B1Qt52qlwDhsrKON1F2GHuIeGpai2MgwWxNFocw7UQO1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9Pkxr1k8+3UG
 TITuKNQfJSTtIBB2Hc4LrpIz2VPLcn+O5jmVeyrg5d3bYYYdtEZ+M/bgPlXXPJLN+qPXACkEr/t
 ba+/pQiChluF42vR9QJj85wn1yO8Ggw=
X-Proofpoint-GUID: a5oUKWQ0tkaf4WtMnwLjW89O3b9uudZy
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2141f0 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=fF9zt-HNKniO5dK11HgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: a5oUKWQ0tkaf4WtMnwLjW89O3b9uudZy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4e6YGJGazlQJ
 05w5jkwwEyWDdI2ePw2KLUMdHB+HegGpoh9tON+nxbZJlpIUKKaQKHIhMu06LGpoa3qwQmYOlgk
 Ohs6sV0LCw8KZwIoBgFEP7P9qHtLMbtOlxMC9zn6wOA8NDkUIxaqia6Z6Ft9ewF72olZHICir2P
 XkCvrrT5P4ak0TAk+apxHHFP/9IxdgRbRC1LQk5WKg9bV7HjpQaa645oxtSpiA+gbFf1Uhs/1++
 BRCT6GBkJPFRScllty4o4I3w6+DWdVxbI6GwmUQz3k/2+ASoSy/3hi5uNxkjk9jS/t/8rvfg4xu
 3uB5TtdlH1usEy9vYH+L88xLDhst8N/KBOAP/j+66cd8YAid9hk3MPrxQ6KrFd1jxbB0vrMhO3M
 1Yj8lkOMwgXU5mdE5f/EDdYDTWXE1bfnLRsQzfboxaGN5tnjK5y4eRf65xs3ZbLLVSEpNsmz0qo
 VNv8TwhM41b/dCjWl5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053

Add the secure firmware name property and enable GPU support on
Hawi MTP device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..26559b1f03e1 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -780,6 +780,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/hawi/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

