Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139259;
	b=wsgFMAfnPs2VrLFgPfOvHebuvScEssy0I/twPEsy7EUMulhN6JwvKJUOCQo3Yr7BUaIf
	 kTZV8CyEYSP6wyaSQHVQZolOfaSFuXtuFBTuyn2xyv2V/KiL8mp8XVMCmhopLJnyc91Cl
	 QG255m/x+M1pQ/vzqkgog5q5Tw9DrkaB6WrFs8Z3lEuiXoiAOOsl1pmkVgIPUHl8fvX+C
	 5LY3TRH6T82ezKkvPjh5e1DkwrOVifD/2KBNtm8aKwTTPTGrAfkjkqUlXmFeVltVmWprq
	 H7K7m1VN3AJz8T7spUZgGEOKly0ELcBp3R0ewfyDDz2Ym4Vxv+OqUBUtpSQJVGW/8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
	b=j3GA5/2EjWwmrTu5N2l3xUR+EaxycKP54FiIGJT/peE6EmjaWq4CPSWIEQ0sgStOKS61
	 ypLxUSLuDT+KKqnxbfhFQYlN08YQFYSwJRMTLQXY5/GAzTHvD/fptgVJcJE9G7ubkm6Fh
	 eodhGzDT1UhmA6kvDozXjgyQUn2ezy3CAHN+wFrbNGu8oGjvzN9cpxi0USTvJoqZIPe2k
	 mLywFTfOSlsimfCVtJOsUdktMdlgsWJJiITHoBFF6PlHV/wz38vk9IVzlPB08Xc8N7yMW
	 B2VS9f+DleEdRAl+PdczTa7YDj0qfsfHRWpHv4Pc7pVavAFNT412Sud+jrK7LhcqrnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgdx2Rzi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679B7606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lgdx2Rzi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6wlS1451515
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:34:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=hKQxqdGfUpIDEqXR
	lqzVKeP8wrLKlDhMZvDQFRJxO6W/F5G3nAUzTEqiHOUtRVeMW+zeoAiCBmMHhz7A
	tDAQRKJ2eneHlWogmZisxIX7CR9kjuhCcL2zq9mO3zSFJu+I7Pvn6HaR6AhBcJGw
	ctOH52OC91H4+lUpwth0vLa7n3Pl2jovlkLJ1bOMi2q0LFzxu/NdgcwWEgwPXy8V
	LC3/h489m3yqBddCGxKlJZADtqpWkQfaDE1mnTA4Fbf8ZzKbLitWBIbd5xCuVUM/
	MRMAitUrpaoW9c7IfTa22qrevnQEwcL67xFltzxU/d55XHf2+j2FH0iRRretUYeX
	+G9exw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2qfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:34:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso13884273eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139253; x=1796744053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=Lgdx2Rzi9pKv0W48ZDpyyZcTvZmZygHq7wIlNpiypQD6p+GfdEHQwxpqHta7ilxUsu
         LKcry3loeP1KsohGIthXskDKCb8TqjwPUb8BzQL2lAt9pbTuLWc23fSsVnUrejeny9E+
         gYONTGtOV0/ebTzNCDpwzBDSPlXmeIXCAB52AyHc17ICN0IssX5ZSWMQuJrrWKKZ/xNj
         0wecqX08uS1sBdcb5ApWZg1PiAI56HQP2mLgnVO2qU9+bipXW6GjM/C15hQ82u+u2JOb
         e+HGRelGuoRHHeTfJ5hS4pOOqWBNDvk2mKLorfRTV6mYvfKftaj/+fskTF3zh7XXk5wu
         Nvqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139253; x=1796744053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=1npK1pYfomlx9HeRvOfbOblK4Fhep0Uqk7ZtO+ogydoUmdPif37NSAu51mX+h9bF4q
         m3CYmEr7R1bUhxDsDUCgPtEXumUAGi5mbwLWeTc0scM5twvjaTrIBs6kBXa7krjSHN19
         B3LQcQoiz3DNBgh1oHojIm0r9fdYBjV5/gOGCdOcdm0Q2avvmw+2Xf53rA1Hitzfkej4
         xRH/iq6ceJtbHSYVbSxhJZ9FrUL6CEoH4elH7170sx29sV+wFEuwhW5Tc3txAdyfhTyl
         ReRjO8OymUatjXqW2HsteXNG3XmLKvuQgowP37jMUciPQoOJsFTe4FbaJyLxA6BzASKw
         Jq7Q==
X-Forwarded-Encrypted: i=1; AL+hErGhW3p+ypOMA9JGW/eaN6JmJWowd/O7DCyW1yACLFq72LWhg95vD+aqIk2N6650SPa09NOp7jtEEU6T8ZGW@vger.kernel.org
X-Gm-Message-State: APuU4Z+cG+xy2xSYcFktZGlSLjEeKWgtUg4Pl4ZvmBPeks5zg2JQB1tx
	ZZGdMAAMbEUfEyWNi2KeRbUkFv2fafX1XdbtjYjkecAR548YuhTDTE4ayaPxF6Bknq+oL3XRhSf
	bzA7IYtJNZtYB4NUqJFlsgrAfEgIePgeZ2HpTmnRCDiBjTk96XsZ0CdlTo7uxkaTEj5Bv
X-Gm-Gg: AZFdTZd3pj7IeRJcpXxk58iXAuOkjxBPWSOUX2FZX7neiwfx+rsb1xFEbtc3z9MapVh
	wCJCkNXeGSMw3EpFuq/hQoiMri4v06W42k2BxdzT3gg3M+G+8T3prdZiV19IPzvle5gTrlJjA0s
	a/ZicVRRmKYdHbEA8pztEzszFmI610yemcKBRQLrHEXuRtj4T9/gf3WaJMcShU6+lU8n5t4/5oe
	ZNXJEYymTh86M1d+Z4TU5GidYwYzagS0cS/QwZMLmmVJ7yqH04kynPDlc0ieb3/LrCsydlUZEis
	yqCazvspyY3l5DEABXdZBQTuI+8OycFhybmOTCT6E/dEQcr5cL0xZkVVr9V+tO3g7JChAt3Ctq0
	pVLqb8IHeCzjz1DOdfJtJxgpApwTOD/kbds0aRDxgxNyY1qOYxqc2szJgd6nmcrhja/9wn+KbfW
	H0VbWG
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606975eec.18.1796139252762;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606938eec.18.1796139252053;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:11 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:50 +0530
Subject: [PATCH v5 20/21] arm64: dts: qcom: sar2130p: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-20-4d22c4b85e30@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1172;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=l9tXhIqTJ4SJRM+WSSD6H6krfnTBmahV9r2gL0Ndhcw=;
 b=KNw3OUNSuQbasHcnf6ryrEaybGnFAJzssZCqLRHCXCu+vFhoQZ+9amJvkDb0CplAvQNw6fcYO
 e7QWNQhE51KAlXGDGUdW3umF1zs7GKQ4u00kfg7BayrS+VzOpMy1Y42
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7I9X4x1ONvK8
 RAn58U689oh1JG6g0qIWoCetIeREeIXFvXO98cVKsIKTP85LjR8pXS7EVFqHm0aNhFZM0DChJdw
 zYJFxDK5eiMr3PhOZHVv25qPB0cm6i/VSMAvrrg1sERy8c8pZLDAzDZElXqhB4rAnHQTjQ6xnr9
 k2OCHL9pjUXS9kc3PPGSktSk+ncahi8rHxZnYG4mno61muiHX3hxd4jhYg8hOpjDgbouhmKi10C
 V4lM99b5Ujlwh/TCDP7iaWWo8PFcAdRTpzqtk5w8BAp1eRB9ZMOi/QWreC+QNOsJB3bkJ1jjL7W
 TtgnU46o1bwa7cJZkvqJJokDOiDJp5tp5Ln2muBR7fv4de565U+VbIo/eVSD2uDT7r76xMPAxxU
 TnB+HQnxqqtfa4ulZFH9is/lvjymd9oEcjlJumhNtblkIy7pAWt7xUhMUoR82Wv5JrerNkX2COA
 JD96ukjqZdhBhk/6/TA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/Vw8OmIqxMaJ
 QmQIrYL1E8B4dcpBKeSIBTZiovZ2B6H19NWVnCJbOICUqpArcexr8yMDfduTeD84jfD5D3MmOrq
 wjYj88eLqB+9ozuPIxxiS7j6GnJXae0=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee8fa cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=BzZyaU2VGnUrTJno3XcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: ZUMNb_AnzrRXxz9u-WqH2kfz8z3Ab8YM
X-Proofpoint-GUID: ZUMNb_AnzrRXxz9u-WqH2kfz8z3Ab8YM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..950fb83f26db 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1857,6 +1857,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

