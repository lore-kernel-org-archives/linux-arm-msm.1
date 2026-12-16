Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424371;
	b=1/UP+nrqcOBqZzPaFh95MrnGbnHyfHOEmUJMQdkZQknQwHQJE97xZ8lvveE2kd98xDqd
	 0dbo77fptj3/Pzv8ikXC1n4rWeWr6iVR2x04EyXlymcPx5Xy+Ytc7n28Sf6Ywk6EIPYDs
	 CXCKRxyb7GTHtvdxwT7EgiK6rIO72tin1HHjCQbxQ4WtHKxFaMBxaKdv514VoA2fSFP6b
	 DANv1KPgoN6YGxSrwN2oqM3gwtZZ+R/ygro3vn21Gy0gSmPAKnyj2QxO3wL7Yb2ivgaX4
	 ZAOA9zgfTnB7i/vVqavckYEMftFQuodGT3APlPD1mac9bHyKwCFqjGaG2T0hGBLDapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tW+fAa7bUAX+iwxOmm1FCUWtiyXmPXTwpBRDE9YEVtI=;
	b=yi7etCcHFyuyWZMH1UnC9ZLaM9jeH8MsAZ7qZfCWTozgB395zS3MWvC0Kk5jUYlxyZj+
	 DAjJVu9LbwTumo1DX2hbfXZLxKuoIueKBuXVd1c2THRXukvpNfUvRCo4BMYursMticFbq
	 lrax3iFHexpCNlN0jGDSm8HaKxS/HF4XzuAUsFekoIbtJFnTtDYxeF8mVUeYcZ0Erpyum
	 ph/Vr/eBErY8+OICNzitYLudwzhW/oDxsK1XcClDRC2gkH1fWZNKucr4LjXB61Vf2QjPJ
	 RJ9/iQNGp/Z0z+v/2hq2+gT6P/n5ytQj7Fk+qu0aux03s/ZsNZn04CfHvrJ2EvGSLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DENxD33o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuuUezIw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED07C606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED07C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DENxD33o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuuUezIw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbArq2935687
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tW+fAa7bUAX+iwxOmm1FCUWt
	iyXmPXTwpBRDE9YEVtI=; b=DENxD33oWTBF55zbWS8/ZacqRYtyIHsisgt4qWyn
	RY+RO8zNKwgrM0xQjzO4fphp03ZBQn0PhWHE6qoBTSenkkGthPZXmOxWpkE5CevF
	vXTlPgjCu1xE/Gt1QsJlGdtTk6L2i5AzgxVLBZ0J5B/ReeqT7QNhsc8ltDCSVDsn
	ZnxhjOcDpa+LUKqpT6lzKWhE2bWFcIB5U3IzzIR2xjK78LZqND5CeAtOLeFBKba7
	ROTv5AsZghzt7V7U5O4qQt3r5YCHWd2Zmk8WT84Yt1GJAAdt4O3n1RSo6QyPTXlO
	3II276CTmpB14t1PCH2ytftsDoLgpYQxvgKI/ZZIE0M2Ag==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gv6t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:32:49 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db10ddf63fso317950137.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424369; x=1798029169; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tW+fAa7bUAX+iwxOmm1FCUWtiyXmPXTwpBRDE9YEVtI=;
        b=GuuUezIwNI7X8j7rC4jp6DmbG4KmAuWkCCMTxNVX2ng1BY0k2kyBCVfX0vIWEKXUiu
         AJbd+YLGowl/54Uem9nxqJli/5JJpmPsBSzkGNc+SI3U8JuZiV8cq0g1iRCgiLOgcKOq
         xlcq7NrkDiQRB3BkeUhlD4XIYLXJnzHRK54aoXhxLTyKOw9XkqWXHDYhsSOsX2e3Wgl9
         OEO7TwpeBYOTic18oR5S/2w0NqnWg6n0hoAa7G1M0GB13eGZZ+aaJW499FOvm8UJOg5l
         vbUXBo/+7Ouyg6Vq6DcfQKiraZc6Pq4i2dNHnu8Dvk0uwlSVAZ/i77RmLJn01fYT/dt+
         CRlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424369; x=1798029169;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tW+fAa7bUAX+iwxOmm1FCUWtiyXmPXTwpBRDE9YEVtI=;
        b=TnDuXBF7A6a+IoZ56h9V2M8qllrU2DyPnj/vLM1xejBQvxdIc8KXvrEytm6h2GxT3q
         +wBNvyXgyhjyhUAEVV9sqvSckwFFRF1ivwHgwso4RNH4Wrm9Z/V8RArTZCa9cMZVUXhD
         RsfbGkJAFO2DgibWZ1Cx0EUoMcMK2ltjOK1MY3qeTeMA0u37a/KqWP9/XnNtsZh01ijX
         T4coa85pizIhoPDiGcXBSR3Ya6Qub9mOLFTSqNfSslBUTPiVBxv4wLnWvsRCCCC9tw4U
         KvOlyjaKgnadZGsEkk+rDeLp7FkIIXabd1f3rasVNQFRzPPpgx/aq8PWgR8Q8WlSvF0/
         5+dw==
X-Forwarded-Encrypted: i=1; AL+hErFedjmb26bEbLHxCsTp4Lz3O2obLJk78RpiI0dJ5vqA4Q0Qh0rVhUITv4VlDMhscolp33jXOGnRBkpYnm93@vger.kernel.org
X-Gm-Message-State: AB4q+uHQqIh41z+qMhBa2DPMwVP93J/mk9a1ueQBxAZgiKe3LnWstRFC
	5hu30uV4RpqI0S28ZPfEEHKgcv3PqGitNsmFyhGEd3JIeoZ8r06oB7rJCixHoP2hMKBaeMF4vLG
	AbWI37dz86N9KsLBtLbzNrzqwjedRDNGKqAg++R0W5ktHElEDdloV7ZHKKX1dOXeOnLsL
X-Gm-Gg: AZFdTZe9744oEwYfgPsJlnqxHf4blMwGFyek9aM541DO8MN2VZ0f0Gw66omP3dj+1we
	knWAGyI0zEmr4LJFs3Pvw89LGJ2A0LzgRQfCv2WlcjCxkt9x0EkZOV0NKrl4TbvXIoTwCLEIhuM
	p3+Rdbb9mzQ85M2yI4Fu1NLATHH348z/r1ICj3qOnuhoI18jbEKhZ4DuEqZqy5nOdYKK56jDd3J
	4iA8H42hbmo2P+12B0PuliKYyWuLIhzl8sMLPm0EpimD+3mwfvfoS4FDvVNFZc1TIhSO3V4+E1Q
	YzgwD58YGbDezNLey+uzZKJrUapIVPWcO/gTKHvEbLW6dxrGDNYxAO3GfwZPH1UKhUCUHO1/oSg
	MrQSTJ49c2shAy+gRVzMAaNcKLau0XV1Ln1VGc0DlDewTQF79NJPTuM94GFNrM6iYAIczFaY3H6
	wHOzTdLk4ruXObAsY1ldCDp2Bkf89/hQoMMIZrOzDZpWehTm7BSzWKQvGVy152Wv5zDRhtQcoE
X-Received: by 2002:a05:6102:578d:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7dbd257feb8mr695123137.18.1797424369241;
        Wed, 16 Dec 2026 04:32:49 -0800 (PST)
X-Received: by 2002:a05:6102:578d:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7dbd257feb8mr695114137.18.1797424368759;
        Wed, 16 Dec 2026 04:32:48 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54fdc92d2sm326081e87.66.2026.12.16.04.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:32:47 -0800 (PST)
Date: Wed, 16 Dec 2026 14:32:45 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Rob Herring <robh@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bharath Kumar <quic_bkumar@quicinc.com>, linux-arm-msm@vger.kernel.org,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
        Chenna Kesava <quic_chennak@quicinc.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: nord: add CDSP FastRPC extended
 context bank
Message-ID: <zxuo2zfn2adq7tpjbbxl2okc2mtltpn7xdy5coz4cpj7sps33u@g6xb6y6nd7zp>
References: <20261216-nord-extended-mapping-v2-1-68aac1cb194a@oss.qualcomm.com>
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
In-Reply-To: <20261216-nord-extended-mapping-v2-1-68aac1cb194a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2284f1 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Lld7LozobZg1X3eDhaEA:9 a=CjuIK1q_8ugA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: 5O_m6rwCQkpASIIidnXnusOJU1w5HUDE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7f0NMliYAUWc
 yKsuxvnJser+eVt3JFaHgUsawxGf1ANKKobVkmM6KAZXMBZYXI6jpHbPRYyVz1Ax6y3mCN/fcsX
 YHoYHhugUg0x0u7fWOKlhIurvwOZ4wQ=
X-Proofpoint-ORIG-GUID: 5O_m6rwCQkpASIIidnXnusOJU1w5HUDE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX0eDARYdItJ3w
 6BkRCwsA2q4PfR5HFkOxOFCxEV1/EFY6TfcwhpXSLB1gYhrZbaBAEikgEOaIdQkQon1tfjGVpYY
 0Uw/Nj/H8CK3pRwSheBUl/v7DujGjLuMmOPbkKhov2pMZm1c2OMeVCl8B/sUjr7+27+3AlQuCkH
 Jbc+QRMx+xq5YhmsH6HkMhVib4H4IsotShvV/DRcP6tlw9c2FKsGKyejoEV6v8RTIreiDJeVCBg
 miAgoGucBbGLHBtxZtmRnyLs3FgEpNkavrWgZM80qCLP57Auy8bY5ovjOx3cBjfI9meQKTqrN4C
 ldUNdsJwBHeTiwCO0e6A5rAKbUSkRFSMgEIBCEjTmO/axbNSfJzmWPY9f/mMIQDcwAahJOpwyjU
 P5iFXmLsTs3+lIjqBKO4JousURNNasVTHM8TXIbcCyjBpKeEKtre03PTY2Na4+sHwa9wEm5Sax3
 FBUBRqUg6esF50SUhMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049

On Wed, Dec 16, 2026 at 05:38:26PM +0530, Anandu Krishnan E wrote:
> Wire up the last compute-cb on each of nord's four CDSP instances
> (compute-cb@d on cdsp0, cdsp1, cdsp2 and cdsp3) as a dedicated
> extended IOVA context bank by adding iommu-ranges = <0x4 0x0 0xfc 0x0>,
> restricting allocations on that bank to the extended 40-bit range
> (16GiB base, ~1TiB size).
> 
> Bump #address-cells/#size-cells to <2> on the remoteproc, glink-edge
> and fastrpc nodes of each CDSP instance to accommodate 64-bit
> iommu-ranges values, and update every compute-cb reg property
> accordingly.
> 
> Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
> ---
> Changes in v2:
> - Removed Link: tags from the commit message
> - Rebased onto Shengchao Guo's compute-cb hex-naming patch and
>   declared it as a prerequisite instead of folding it in silently
> - Restored #address-cells/#size-cells on remoteproc and glink-edge
>   nodes per review
> - Link to v1: https://lore.kernel.org/all/20261215-nord-extended-mapping-v1-1-48ce24037036@oss.qualcomm.com/
> ---
> 
> ---
>  arch/arm64/boot/dts/qcom/nord.dtsi | 140 +++++++++++++++++++++----------------
>  1 file changed, 80 insertions(+), 60 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
> index 3bae5438ba0c..79e676dc86c0 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi
> @@ -3054,6 +3054,8 @@ remoteproc_cdsp0: remoteproc@1f300000 {
>  
>  			qcom,smem-states = <&smp2p_cdsp0_out 0>;
>  			qcom,smem-state-names = "stop";
> +			#address-cells = <2>;
> +			#size-cells = <2>;
>  
>  			status = "disabled";
>  
> @@ -3065,18 +3067,20 @@ IPCC_MPROC_SIGNAL_GLINK_QMP
>  						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
>  				qcom,remote-pid = <5>;
>  				label = "cdsp";
> +				#address-cells = <2>;
> +				#size-cells = <2>;
>  
>  				fastrpc {
>  					compatible = "qcom,nord-fastrpc",
>  						     "qcom,kaanapali-fastrpc";
>  					qcom,glink-channels = "fastrpcglink-apps-dsp";
>  					label = "cdsp";
> -					#address-cells = <1>;
> -					#size-cells = <0>;
> +					#address-cells = <2>;
> +					#size-cells = <2>;
>  
>  					compute-cb@1 {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <1>;
> +						reg = <0x0 0x1 0x0 0x0>;

What is the meaning of the addres <0x0 0x1>? What does it mean if the
size is <0x0 0x0>?

>  						iommus = <&apps_smmu_2 0x0301 0x0040>,
>  							 <&apps_smmu_2 0x0341 0x0040>,
>  							 <&apps_smmu_2 0x0361 0x0000>;
> @@ -3184,10 +3188,11 @@ compute-cb@c {
>  
>  					compute-cb@d {
>  						compatible = "qcom,fastrpc-compute-cb";
> -						reg = <0xd>;
> +						reg = <0x0 0xd 0x0 0x0>;
>  						iommus = <&apps_smmu_2 0x030d 0x0000>,
>  							 <&apps_smmu_2 0x034d 0x0020>,
>  							 <&apps_smmu_2 0x036d 0x0020>;
> +						iommu-ranges = <0x4 0x0 0xfc 0x0>;

It would have made any sense if <0x4 0xd 0xdc 0x0> meant anything. It
doesn't. The regs should be 1-cell. If that doesn't work with the IOVA
ranges, fix the core instead of declaring dummy values.

>  						dma-coherent;
>  					};
>  				};

-- 
With best wishes
Dmitry
