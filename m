Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334862;
	b=lSCeUJK/QslRw3gvMhuN3a3rEYodyU+QQps9+OJFQISdLa26SFIUFir1bBQEaCoZSf3r
	 CCb6HqcqBZkEOzrI42WmUGIJTjpRO7+18kYi+KvjAcgCyzk1woMfVDYgwjjUybYFAEryq
	 cwikjaaCbQ7HDpYJctm6KcqPY6Bezu3bgp4UhL2hdqvDg0Ssql4WErBIerEF/A37c5aVU
	 9uTZKuR1m/7vQirTie9l9qtGTpuJXICbvHi8AdkqMWjMN2Zwk9JM4ZT6ScrS40jV+Fctt
	 F40q1saXDlWtTAjOtZJ0+m3phnB72BUQ70qGkvQZnU4hFX2QOA287JacvYKu571SmDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
	b=it949ZgryaQReaDuEUvND5/8MA1W+rM8vB2NdOkZWeUr83EoSYgocjOM83M2i7nevPky
	 s96tNutJrfMx/bqcTIsptcgWpFf88uOaX7T0yB3uFyPmkIs3NZ6ypgRCb1pAc6wWsIUjD
	 cmU7bHIr3W0bDyBewu+xbPXhLNf12c53Nh8p8phZp7Hqx1ZebbKTaNiUj6a1vAgCyuMr3
	 bQ9os9ty/kvorb4eqczYRGoto6x/zK2fZBkvEm6zCmC0/rWuIzPet+F9fDzLa1NfKdJkR
	 IR/0xC7JIX5fguZgYhoS3E7fMLoVN5KfV8EYoR8Gs+ZqLH45rEcf15HB3lnvm1v1xbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8EB9606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8EB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QH5nFHDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FXfsA6u4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAQ6UH4029536
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zzFJthXX5ZcOLRFEiTrKB586
	cm+vQMxlONzmlEsK1Ro=; b=QH5nFHDuGNI8R2XU7ZAWKh3X+xe5iMcVuLwxybHa
	BvQqIYnZZdJBRTcF8T+GYTMJdFec9Z0rlg+juTLb2ApvYAN8Nc6a3AxevIx7omYD
	aD0szrr7Sjkps3sRYGYXnhTlrZQfXjww4K1Kg3rRQq9aROGrbqfVkLun+MGQ40M4
	lKOuvUfqHBz7GlG98MLThs4zSLmJjqZmLZOQQdJzMtW3bsEzgDrODrgn+DCVFUDx
	Rh9y1nuWjLWa+SwegtSi2ETYodWa6Gm3Hou02Pq4oDoYKHSGq9Khm1YMTbFE9VgZ
	nExK361vhTITRBcSu1yEGsQlh5c+6HSY5CDtOhLo9SUBQw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09jtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:41:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363763b556so10111381cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334859; x=1797939659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=FXfsA6u4dvoJP9fxdQGhwKEs/E5hU13wwnGy8zO4tCnhipwTHjdKoHq9BeNByEgGDV
         6i5qaq3C0yifagVkkkpWA5wnyKSdItm8IqZcA4uSF63Zq4Jz61PrGv/6bOP44lkFcZf3
         KSWW4M2GWtePK/A//majDATOxHwBMHO1kPqFRBuLrd1BJFIe0aOF4i6pXBz6O8oVdTnX
         FCwOdEPLoWhUJw00irZ9DPsR0UujmTCQzvLu2B8USzhZeK4IlLoc8iTV8+LbHAIQ6bGH
         R2nou/SLrF8pJxAPnhszstAhh6KwXPGzEhTSpQNeIMU0gCP70jiufe39xjDpsyz5pKsA
         8lAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334859; x=1797939659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zzFJthXX5ZcOLRFEiTrKB586cm+vQMxlONzmlEsK1Ro=;
        b=GfUu2LCsyPNYfN7TYaHyjOf7e0jvQ7EFxgSEcrjTSuArpIoK+1p0e1wGj8IT5rp0z9
         8sKY/sKSh8SsZEV2e/OdEMz3yOdxAqIdiJlEdxML17pYNGyHB7kN8fKm3k2royLJFyK9
         hHJRDrkHpTJ/lDqeba8BTOMhX6tpjGt/LMaU7JOIEa633qz+pz3fYYeLgCWiTvd6BiiW
         gOclaAi7c/Pl/7pCqpEFNJ4ouTIOrwO3MKuNwDtlI4OZbk7TaXL/rPmq3hHRsIpG6NL+
         55w9g4JKIZzkmVeA4EKvMi+2txsd3P7UUYT9c1A+gmOUG09k3reQuDbEedlTOtTSYJQ7
         pPbQ==
X-Forwarded-Encrypted: i=1; AL+hErEtmq7QD5hbWTAdarfkLtxZWAfXQemLjgKoah+6kqJskDkeM181gRqVgcBbd0L+eGBE6xAJGYc8480i9R/j@vger.kernel.org
X-Gm-Message-State: AB4q+uGc3QCRuPgBJjgulwrZGwo+u5nfEw9fEQbS3UyMdn8Exkz98fUG
	klNxbduVmEdA4wR01k6YOa1r7L6CZ+NqPwEBo6ideNm9cdWTkKWufnY5wNhSoajjzSTEqD1lyIQ
	VEhd3P6USDEd7vwvKmLCE4MK/imQRNfiRoKhhQlvQngFaFAqmnsFnTlYSW8NWlnhxDUaP
X-Gm-Gg: AZFdTZd5y1iEV9WqBe3Icr+aVEeP/1DlxnFlM2vBVeuXXE9EaKbjmz4WMnFEpHsDNm2
	WxynjbFdbhy6XyuN6FLmQFFo9ZZL2KvxSYAIbN/u8soyb/XwT6F/yd2dpYd7d5FM3IHp1UbhFgI
	5+MWmu/TnQr4T03UoCL8GhoSCwWwpuHPkcqGjF4Fq1tdPgFt7IFLGo3PSDh+PKMr1/sEUs8R3iM
	mmlDNSBv+K1bbghybv1nVj3uG5yJQA5JbinU/SBn5RHuVJi6drrhhzZFde2vOgnj6+eLy6JZ5Bo
	D2YtCrkXrhOa4y9w1KNl2QD/dGfizndacgwAfaMwiE/edN4GCMmIkTt8hOeaeaXIhJ/1NMg7l9C
	KkPiI624pLaoId+aV8rNPh4zlrLJYiK3l8fAGk/RSPJwwixJMIuFBruwqrchSTTFAnP8c7I+w
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77390231cf.13.1797334858886;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
X-Received: by 2002:a05:622a:5446:b0:560:27b3:9851 with SMTP id d75a77b69052e-56027b39accmr77389891cf.13.1797334858331;
        Tue, 15 Dec 2026 03:40:58 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm3239780f8f.42.2026.12.15.03.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:57 -0800 (PST)
Date: Tue, 15 Dec 2026 13:40:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
Message-ID: <6vxpn6dpgs4eguz5y6fgouyv2okquiyzavzxte5th4mdzrsln5@6pnjjhp3znyb>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX5z0l046N86MB
 0ZAkL6xm2vry6c/Libr3QormFEdWmO2KkJ3amvDOnSA/3K7uJSNnSBk8xYdRrxNhQV5I6coIri3
 TIdcnVpUbrbgt2ySS5jlltAmNinL1monccPBqq3jZUaJLVL5sbXDsDvTmY+bnhviUGUXwMOe8ey
 7PivFZYVAPhEdLI8DDV5rkeyFcAxi8BlB9ftIW+nwLT3XXWF4YKvbkuugkn8CKKCRtpB4Rci7JG
 v4SF1gxM29/H5Nl1aZaQn2IJTtU8m5Sd3tv6FWjh7YlLNR0alePMv+WQ8k8N2LKLx8FzJHsyWnl
 nZpLMgLhDqsxtJPLTcNnOaWr/pWaD0azsz19o1K1wGmFcYn4kWO8fUthPjC9fMQm6vhQCf49tK3
 YtUKZi4mvA4uqWa7bnP1wJmfVSVQqO4QqV+8Bftv6Uy2wr1LcOq3+i0t3DRwgwDXYwgw8Yn8fN5
 6kZ5rCQ5l+/kDbFfY8A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21274c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=SIEDkH9lp5pcqqo7mPgA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NiBTYWx0ZWRfX0TGMsvJexLWW
 RW9eX/LJ2uuZFW36/4ObF5HRRu69okywmu9d9hah3hkzMkENNV6GRAYzuXNg3rC6a7xJnNNxeJq
 D+hiyC9l1+dZIKAyqbJBMVz048YoiTk=
X-Proofpoint-ORIG-GUID: 3Kmy2SK0mYnGVNpomnUPmmdlxr-WDTpl
X-Proofpoint-GUID: 3Kmy2SK0mYnGVNpomnUPmmdlxr-WDTpl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150046

On 26-11-30 16:00:18, Deepa Guthyappa Madivalara wrote:
> Add the iris video codec device node for the mahua SoC, overrriding the
> fields clocks, power-domains, resets and opp-table reflecting single core.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
>  1 file changed, 77 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
> index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
> --- a/arch/arm64/boot/dts/qcom/mahua.dtsi
> +++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
> @@ -150,6 +150,83 @@ &hsc_noc {
>  	compatible = "qcom,mahua-hscnoc";
>  };
>  
> +&iris {
> +	compatible = "qcom,mahua-iris";
> +
> +	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_CLK>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
> +	clock-names = "core_iface",
> +		      "core",
> +		      "vcodec0_core",
> +		      "vcodec0_iface",
> +		      "core_freerun",
> +		      "vcodec0_core_freerun";
> +
> +	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
> +			<&videocc VIDEO_CC_MVS0_GDSC>,
> +			<&rpmhpd RPMHPD_MXC>,
> +			<&rpmhpd RPMHPD_MMCX>;
> +	power-domain-names = "venus",
> +			     "vcodec0",
> +			     "mxc",
> +			     "mmcx";
> +
> +	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
> +		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
> +		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
> +	reset-names = "core_bus",
> +		      "vcodec0_bus",
> +		      "core",
> +		      "vcodec0_core";
> +
> +	/delete-node/ opp-table;
> +	iris_opp_table: opp-table {
> +

Nit: drop this empty line here.

> +		compatible = "operating-points-v2";
> +
> +		opp-240000000 {
> +			opp-hz = /bits/ 64 <240000000 360000000>;
> +			required-opps = <&rpmhpd_opp_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +

[...]

The rest looks good to me, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
