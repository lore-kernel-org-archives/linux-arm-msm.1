Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145860;
	b=l/wy3VJ1fGBdPWXZfVeQIRe8UOBSyPCXEp6CwUDsu3R4OuSvgYDt/WxF5iss/HCDfxWU
	 01b8SayZeHDJEnLxsn/rI5Aft7DHugfp2l0qNuvTHQwI6vhL958oi2ocjiHdxEZUACGWV
	 SC0NxmockpRWKqdbFvDxFOyFWsfMSXi8hNitVKEFCvELPRApY6QkzdLHSVGDBCks70i1f
	 c4pz4ZLXObHfB2pC97g7CfHhjNzsqmKsjf+JOcxfeGjAPlIsGf1tez4qK8SMAN4lMDzTT
	 gS6SfWvgORJtmxTz6BY1+YpyD0K+12tuOAt7Y3MwXchm82EIbk9mkZwr+qqYFvBMndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
	b=u4/Gp8FYIazDi45+vANhCMM6lGaBWPIQbV8mGOIu4by4qo4oE8nx6ErvHCGWs//SHVXt
	 4lIzJFttAOM+v/OpeZDNO0yt9IE3HDTXMEL9nn1U/ywchTDj/ALJjtiaPiTNEW+Jlrmgk
	 GFucGbnMTX7NqXL07IIec99qIOmnXkKw/cIlIhfBFk8K7pUko0AIkjkrZck5/wL78c8X6
	 UXm65TL9NMSD4ARjd/8TIeBmpS97GAzGhqZ7rJlmOuUBQCdJ6a/fUSnaifFS4Ny+Q/ZZm
	 B7XkeVPDEPgifzTqvA2krydKDL771c+Fq9YL0gdKjPQ0TUoGzevhCegHE0E8ZVh7xiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mOvmBGSZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXxjPiYT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416F2606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 416F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mOvmBGSZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JXxjPiYT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wil1451524
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:24:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=; b=mOvmBGSZpfU7emed
	NyhJ7qR32jFb23fM0qvmDvgmVON7cXhlK6DVpOp+xTpErce1yc4N7Q0zszSnKb2R
	Cix4PCGgY4wkOSC3LWFzdsuQugg5eU4ytnBVcDCafzBpEsnFrBgovMFL2/ADB/lo
	u3/aVlZV3Ip2LVgOAnS52Bukcz2tlJ6Fi4j1btLi1ftDyNX9vM6BHXgr4b0W+QZt
	7hLvJA4yAJMxgRtXTufbAV3gLV/SolYoVp/vsWivqSmocXz3NvMNRQ/g44tUg0p2
	mMxZiZaS7RafBXyBzc5lRKqA1AquiuGQXpuAtCVVJUNKSai6pnlOeK9b8BxkT3pt
	QTIiRA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts39fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:24:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13992332eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145859; x=1796750659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
        b=JXxjPiYTvnaCvlGEw3TubJiTlWU/Tiz8qC7oIVTLZQylYupNQ5gDohfZo41nkNeeSC
         BKCGObE654EdpSPfjovARk53YmMc+QsxhAurU0S7rfrvUoyJgbE6NdnFYyVHhyWMKaBQ
         SHAY3iDQbd/d3bHoLUPPnUcGP6XM1PZDbRGAiEPqQdokOPkqX0A1FGmPO1eB6jJ3BRW+
         8QHbDBatEAvM317z4+vMMHHmd3spdJ1eK7PyTdjuHtu7tbUmOcNArjL3ht3RvlrQpPwU
         WDnRln2VWKMObEMNCnKV6Ay2POKm8r0TYN16kmeetT7uJepo04f8KumwI8WjgCem8eOk
         9XQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145859; x=1796750659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
        b=iU7B1MrrpfdZGFCmLynE4TIuSYzBVrky5q09uPl0ywGQX60orJxKSneg1S3RQV4YfV
         joXAk85hYuOPfDCM398WjncI7MPtWOUxhxbEIVpJYcDEfMJfvfV91CtMuulbBCVd36k5
         NxP5r2WAxfmtTf+lo/QBymQMuHdRejGevOcMGSrE4qgyk6atbicovFr7d5hnBDKEOUy+
         PipMaDaMrYPGQCOhzdlUTogVPnG15foNaGfPI0VTfpFZtrfcqfQtnVRY0CR7NhIxisdd
         UwNSE8fZRDQcQrH/L0qPjBHZbS+ljoViwJ/aQZtSUgMI5OhzoO6ZVV9b4W8cTnzZTWAS
         97mg==
X-Forwarded-Encrypted: i=1; AL+hErFz6IlcHxh587LgInDGltAhah2cAZGvRRlsEPrD7Gjde8mIGs1x2B9Xgu+bNWYVIujmcCVVvU8YqlAcMLEN@vger.kernel.org
X-Gm-Message-State: APuU4Z+eMrfvYqsT4xY14VKi7eMPM353fz2AinYboyIfckrKhGioOfsX
	yLqK5eDiitz/tD5gwEX/YifNIYKY7651DTEin+8z4oKkeL8rXmt1X2CNNN/0qh4Fw8C1vyYHUJh
	vjNhYGu/ijqpdPdVFlVI/JCLHK7hRNaVET5QheA0eouTr6K2RHz2jWci/HoSOTJqZIc5z
X-Gm-Gg: AZFdTZesSrx/J4J5f6AwMksywxv4qQ45Mxavj+yuSl3RAJEMnUsGCmMZGrKFDoNWna+
	ple3ZxCuzqsz9Bivx8GXtBjJjL7tFp9EcJkPVnKT6bvH5KwoeVnGhBjUkSSlNsAskgroCufejQ/
	LI5uFCQKEhSI5IZFPUcBW3newKZFh6N320wxJXOXAL/IF1NPtD23MJexW+CTkApiaYH5svbmHq3
	Sqg7lqShNtsndfwecP/6O5Iyy3xaMfinUfEIicY7ZpRAUgDCYSzIq/7PfAJadv0LhKPHXphc0Ib
	Ix+NoJkd7KfEO+blCT8WSMSLN5/XFhRf1nszjsL6LEUzhDOOJ6oPfyAVpz4b1dqP6vkuacRfge9
	3I+2p99KJn84QP2D+6pAz50i8mM//NpQzqL48rmyjDJmAnggX+FURWTEiZTFLql2g5lQPGy4b8Q
	==
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr27332702eec.16.1796145858607;
        Tue, 01 Dec 2026 09:24:18 -0800 (PST)
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr27332655eec.16.1796145857759;
        Tue, 01 Dec 2026 09:24:17 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:17 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:27 +0530
Subject: [PATCH 7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-7-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXz7Bo8IGFYyPW
 LYDVKgFYnK3TLtt0CopJjlqjudS5VM01r3m9bVrCLG+/KzGsgZQEumNHVna36LUgSl+ZIYi088v
 jvAq2k/ikSvmco9dSl9BZj3q/9vUf9qEhtup9YsJ/2uU+wua+V2M2fqmiMz1BWUR7mZmB9PEUWj
 ps/q8lKRzWzNhqyTLEE6I4YVDs1UbdYd4mC+wRj13Gk4Q6ojWEyR13iA1qcnnYDWVuXi4uz6HKK
 RhEm2nzd+etttbqnK4Xva8FmaHKAR8I5JY4/Ii6m8vgBcK/VQB2EvmIwS+9WPuxf5vFhoTYcBxI
 XDu2r0NiDWTAMGUwZ2yCYBuvNVPR89BDj47F//wjjV9XL9METUVCNVbxAIGZAhFgCzyyWtVo9Rm
 Lx+4jHDf3dvFlvucG1Kxa8YQxPaRaLZeXmvgFSq9Exd9Ieu/frHxKQ8eD2/q4RpbsvZiYtBlyH6
 fwYOtFzsjs+sWtP2v3Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/WZKZH9wzP1l
 Mo1Ot+tE/w8BBRJ8u1LbmiRc56pY2GSDkRyvGbzhfvjeO3TwRnSsloWslak8kMD4bCgyWH2jhN4
 2vtDkMIbpteMFl/zorptKaKCOSKYkSc=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0f02c3 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=z-oO3ID8Kbhv4MXXY_oA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: O_N-skDBFTkV1Gb5fRuAjR0Fvy4IxmLZ
X-Proofpoint-GUID: O_N-skDBFTkV1Gb5fRuAjR0Fvy4IxmLZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
Eliza SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
index aaaeca8e7bb7adf5743e2a6cc0c58fce0b81cebf..4c413d082a163aa2e324c9e8f4504c417e32de58 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
@@ -72,7 +72,7 @@ $defs:
                 coex_uart2_rx, coex_uart2_tx, dbg_out_clk,
                 ddr_bist_complete, ddr_bist_fail, ddr_bist_start,
                 ddr_bist_stop, ddr_pxi0, ddr_pxi1, dp0_hot, egpio,
-                gcc_gp1, gcc_gp2, gcc_gp3, gnss_adc0, gnss_adc1,
+                gcc_gp1, gcc_gp2, gcc_gp3, gnss_adc0, gnss_adc1, gp_mn,
                 hdmi_ddc_scl, hdmi_ddc_sda, hdmi_dtest0, hdmi_dtest1,
                 hdmi_hot_plug, hdmi_pixel_clk, hdmi_rcv_det, hdmi_tx_cec,
                 host2wlan_sol, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws,

-- 
2.34.1

