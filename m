Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730738;
	b=vtzSSG2URPyqLKDY4Bo59+FN6Uh0fuIr2/ZjN5oaWdrt7JnVIrxGF4LlSwYBxeJFq8Dc
	 plmjTXgjzqwgG3xd67mxwqJylZfHpLuBJ+hOx7mfQ01UQEUT7l9vc1soU6x1HT/TQAx11
	 ivX6jpbwmm4Umj1SvRjZa29KHV3qDd972FkDmL3xEIDWwv7bKhQbwh2Jo3b8C1cux45n3
	 W0Etm2lre1x36VQhF942CXFyPRjuamJ2wCE/w/ol2tylqjxVhFcOQSHVfdj0Nu+T1SRBN
	 d34+n3dUJj1HVheO+hlYp0wn4FNuV5hti+iO8aFQcFSrt34Mh+9zbGGnuZD01XEgnAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
	b=eV7wJxHKSb/Qki03JxFz4EPjIqVHpF5M41rIYIvXkVDyGjcK0FhqN9oYIS2BLt5F00PC
	 YqwlxzAKy4mIcyqY/CYGQsOxXTIi5QGfxlRspklwGpV4Nf/CMY6WBLhjmMG5KzrA4lHpY
	 B/Ndf+92REWPmXRV+HACFDzFv3pbS7r0IDDX4ce7vEPXUu/n3Kiiyr0+gOc8HnbNtDbvY
	 8itJ7xzVakgP+dASwvnrKnQWx+YnhU3IwoZu/QxJgR59ggV0Vyoo3DHNlKR4z1bsQDeIk
	 DD9u37IVtXdl24GHkAyd0Zc5RhVxMAcA0pdvq2QMkXNYjqm4fWZ8NMNgAOHn7STvTag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzAn8a3j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4w+BK9g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEF0606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FEF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzAn8a3j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4w+BK9g
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8BQYAE2202367
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:52:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=; b=LzAn8a3jEG68oTCL
	S+4IjT6BntkAue+g0pFphvFxflPzzhv6C92ajKEnbT6ejWLfsor/c2xcN4gqXylx
	q6HHOvrxBLTl5jIrt3RBPlsFVrViQjhC7LWASjRp4EZaolc0LRpxaTBnjpxbZpq/
	tBba4i11STKYcNCCNtEGhOifAsWmYthSpq1jLxACUr4ycOlIc8YBDMP86wzlvokO
	2wkZzAfYuvQ1vBKDoezzytOQhWCI0fcm1J5h1ZvqjkK2KUTmpedZErI+VJWeoOw6
	l8Tanf6f9h7aA8FHS3tPAXSHpvOkO1NcgrgrwMM2CJx3PENgcv328lfSJTSOZ2e2
	0I6vTg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3errq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:52:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso4147363a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796730735; x=1797335535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
        b=S4w+BK9gRF+19VCMi8UN2r3hiFU2YcO5iXcO7iAPfzjU3M2L/gL2kG5Z2PfQJvpRAT
         tzZj4IBKEqHjA8GfnYgyoOgfdKijbUSabdtzcTksopDiP8cWAABEF7euHCJgqeovO/IR
         Wi9i1R5+Y5VdWepMyds8AyHGq6HKSYyC4axXzXxFhD0SRNnMCPJJMsx1m18SrTwduo2Y
         M1SS9q7kaxT//LXgPzfxx3d1ddsvA87qNy7beBkJFuHbL1e3TEBDE5AXDalOMa09/K+1
         pKtsBy3444X/cFH9HLU/GnP7KLIUFOuI/t7fJaxU2L43Hy6hlWtFbLta5EP7FPoW92Kb
         eObw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730735; x=1797335535;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+b3a70pYglOBlvj07Ppng/BD5kqyWN7A9UlUaA40jG8=;
        b=tj90BqA4dT2JKnnHOkh/RfA4qG2OzB0yeJtvIVMexeoe6OpeUTCNfjdMP15MqUDk+V
         k0DIyM1I/jiAytWguHNSSvD2n4nlO+cUV98dgRUs8/OcF+wbRZ/5uvNrANdENOdZFi6x
         6zCWg7xpfzqfiBxVq3+FwvMfNBSalcM197lQqxeNbCYKS3ERDe3wXV4QH2iTFbeFNj+u
         u2mLoDsqmPxVdE+7zD8ufqyq4goJXln3ztlbL6lWC+s2ORR/d0jwNtOsbGHA3nG/s4YL
         8DszARnd8gc5qT3hmMEvtSXDWwojp++yGE0M4YYp6Ssf2YmAKtdbAvzhBrur5qfdnk+u
         pDmA==
X-Gm-Message-State: AB4q+uEd+6QG7gQ7tWE5mcSm+Rm4p0Q95DcukngnrBzhNTnxo73FkEg3
	UrPESyHjmEQqT0yf9oAjfmr6WfXn/f7uizyHp4e5fyDM2zOgnwTwkw34dB+OxsTF3JLQoZJ6Dyl
	lyisCeh2tPnOaFFOcf+WVcQcCNcAcOMvN6ZXkbvEVqwwOb+Vx71qF5LPS0xbBmtSrnzQO
X-Gm-Gg: AZFdTZdeRfFle5faiFMhdYnKEOL70QcGil9MllfxY7UE2v4PoBsY6+s1brEDCIaEjUL
	bMvfU1EmwzdVKM0YWFp1BbD+L06WDRFBmM0SjspwkaNzSq9CWD7K7ASiVFPsMrN+fayacEPf2Sj
	rlJvC1R8FEYjIl8+dEzX3LygpA/fa34RkicuGWeF7KEwRQPR/CU/wS3vuqbDIYNjP4Eze6CCEN+
	fSKGsNBHBd+E7xsMQJpHuWapnxNy5OKltMWg/zVpn+p4TdbS56QSJ0nISDym54Wj96dqMFVcSjJ
	FTN5tsDdQpL5TXgqz/U8fWAnhpV44+4oRanuxgkQYF8SzksEGBia2yg2gOYaVrbqxL7ilzYGe2G
	AqMe9MQJ1I86/E+fCzsqgAgSdcwVeORKwvlj04bm0EHFvxSBC8Q97nzGxrUlX6YapNMHjI1r7hs
	Ra
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr11574550a91.50.1796730734893;
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr11574534a91.50.1796730734431;
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm3909476a91.9.2026.12.08.03.52.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:52:14 -0800 (PST)
Message-ID: <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 17:22:09 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _R2luphVeNDYI5kthsKjHKeiFAqt5mEZ
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17ef70 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=nLhauNp7qr2LbC_QPbUA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfXxehqBjo2iIWG
 t/o9/oacRXyYJsvvdHZLv96S3AZxBBHs9Po5sb2eSUjO8H5qLUHpDhDGOiZ2IDVFSu4+XMiHBpv
 ddpczQxc3GDcRTu/cFieBy9X1dZscQs=
X-Proofpoint-ORIG-GUID: _R2luphVeNDYI5kthsKjHKeiFAqt5mEZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MCBTYWx0ZWRfX+fCD5nLoFB3R
 prB68ShPV5Rlt2zMp6HBVjn3V/Fsa1S9Cu+Dz8pKVpTugvWzl+QtLf64EKC7ZgywR0QTT9Rr9xx
 7IG+fVclT9BmTC2K/asa2mvo2R+VhAlRm9f2ZoY8UG0HWOLAYMKuEa22FsOh5UJIGs5blKem6hU
 zXXafoZRDQsRYF7mE0U0E89oPnqVGTr3gmDPEtm0NotoiuQ5bWrp+xnMzqtbbc+R4Afezosrt8g
 3q/RnpRFsnn+lBnUUOazrjgopCExuo/cAtaoXz5tnWMHNvELs2T925mkcbADhyijZE8+dnip8ei
 NiBFihZIWkwRDIneCxnTQNKmDWLKI0SVAHzZNsvcgFKZrFqwcijFdkmh/GlL4qgOOQAsdzLfqLD
 u+SWagm3ucCOdRvNcMPz3iB/6QO+n+tVgxKostdq1G2UGOKjHtUj34NkIEp8BUwHdtmlP/eD/pj
 EOntumPVQaqXWOU3zEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080040



On 08-12-2026 15:53, Wenmeng Liu wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> Add dtsi to describe the x1e80100 CAMSS block
> 
> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite
> 

Commit says 2 CSIDs, but DT describes CSID0-2. Should it say 3 CSIDs?

> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
>  1 file changed, 370 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
>  		};
>  	};
>  
> +	csiphy_mxc_opp_table: opp-table-mxc {
> +		compatible = "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz = /bits/ 64 <300000000>;
> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz = /bits/ 64 <400000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz = /bits/ 64 <480000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};
> +	};
> +
> +	csiphy_mxa_opp_table: opp-table-mxa {
> +		compatible = "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz = /bits/ 64 <300000000>;
> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz = /bits/ 64 <400000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-480000000 {
> +			opp-hz = /bits/ 64 <480000000>;
> +			required-opps = <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +	};
> +
>  	qup_opp_table_100mhz: opp-table-qup100mhz {
>  		compatible = "operating-points-v2";
>  
> @@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
>  			};
>  		};
>  
> +		camss: isp@acb7000 {
> +			compatible = "qcom,x1e80100-camss";
> +
> +			reg = <0 0x0acb7000 0 0x2000>,
> +			      <0 0x0acb9000 0 0x2000>,
> +			      <0 0x0acbb000 0 0x2000>,
> +			      <0 0x0acc6000 0 0x1000>,
> +			      <0 0x0acca000 0 0x1000>,
> +			      <0 0x0acb6000 0 0x1000>,
> +			      <0 0x0ace4000 0 0x2000>,
> +			      <0 0x0ace6000 0 0x2000>,
> +			      <0 0x0ace8000 0 0x2000>,
> +			      <0 0x0acec000 0 0x2000>,
> +			      <0 0x0acf6000 0 0x1000>,
> +			      <0 0x0acf7000 0 0x1000>,
> +			      <0 0x0acf8000 0 0x1000>,
> +			      <0 0x0ac62000 0 0xf000>,
> +			      <0 0x0ac71000 0 0xf000>,
> +			      <0 0x0acc7000 0 0x2000>,
> +			      <0 0x0accb000 0 0x2000>;
> +			reg-names = "csid0",
> +				    "csid1",
> +				    "csid2",
> +				    "csid_lite0",
> +				    "csid_lite1",
> +				    "csid_wrapper",
> +				    "csiphy0",
> +				    "csiphy1",
> +				    "csiphy2",
> +				    "csiphy4",
> +				    "csitpg0",
> +				    "csitpg1",
> +				    "csitpg2",
> +				    "vfe0",
> +				    "vfe1",
> +				    "vfe_lite0",
> +				    "vfe_lite1";

-- 
Regards,
Nihal Kumar Gupta

