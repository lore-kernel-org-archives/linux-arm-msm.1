Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042020;
	b=z63bCWVVrdMFUtr9ZgU2IFqtLnBsbztusI2nayz8/LgntKdWcaze9pyMFdExz+9fXw1H
	 co+3RBnNaDYSvSh0yoFMhfL23ei1qoga/bLcelpWAcpot4MeltvjdDWAFUqTFMMxwc7PG
	 r0LoUKjCiUbZ40TQH3NH0gh88f3/1bpjCHXz6Is0K1NvFAoO4NdLeiSaInujwEjFD9Vx0
	 N+/mG5O2oj/NCDaJGgsTEf1jQngHAPjNr+DSz/XkkWIcNVX+jCL2pkiHpHBAKG+JpS4fm
	 W3rJoIVb9mZJbDaw9YeL5Y5iWc/FndSsSUt3kLhZMiIrEQ2U4098LFY3jhycyVwmtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042020;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=;
	b=GFafBOqjY3U/yDs8lqq4j/xOnfhK1ziBr4vg1+sqgCceIqSaxX3zcm35/bgunNV3SL04
	 oNrrs6Le4YTe0R1sF7maR1Fasrhu8VGnWuktMDgTtF9ipiwImGzTQoo8GGcjWHqfJfGCA
	 c4DHaNVF9UggIod5XYMMr7eS6EPQKEsY77t0I0548QwxvNYMPuwWXMEh3U21hOaGFLtQW
	 INFgnBUpsXICln0FetdX1Mbb1JI+dJaRMJWOax+U1Ma4aAbOPKZdzfHjSxLnHNPolzwqB
	 z9pNV6xlUO+uRDzJBWberoKsIJQkG5xC6nVc4RJ5kyay/gZ6kRkDi5Hg7sVuaA1DdZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C447KZQ8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSO95TBV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E1AF606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E1AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C447KZQ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QSO95TBV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0kK576169
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=; b=C447KZQ8v7xe+Asb
	spDp/4Vy67ESUYlrCTKW4oNVCGTaEcqEsz6lGWhYYd557A8DodMo5gBvIY02nARN
	+1xwzx1XuONRyXWlDc++NgXybz4TKa+NyYwYrPSi17ZcVi67mmbi7rDSxW52ypB4
	8rN2j3FnJ7fjEqPndVpUsZ24igPTMKBmdIxmhJRyVgAI8bxLOcOvHD3Y51LNn5qo
	3eSzaNJqB+X2Pzjgjga4KVFI8afu+/ZBYvEvs2KpNdYj9p6dyRdoP0J2tez7CMCP
	mf1tWckaOOs0Ltvqy8OTNiAkqvo1+5DHsA/t2Dk9igExitGUCVhC3Bhttc8Qng7S
	80qdMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh849-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:39 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso76995685a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042018; x=1796646818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=;
        b=QSO95TBVlI5gc0uKLinq+dKyCnAXayNegjkKQH+4X3YtncuYOO3SgG/JlkBEv+BEE5
         Ev6dbPV3fxF8getw8W8fwLREvUDqi+pvOLZ0wOsR5Waw1VPY8HC1r5XwpGXVgc4N3qvf
         zoVgGD+W2apF7g21lmPL1Vdj0zRjBfP656hE3fOj0kC8QI7YKWNcLcqZeSrkUtdvE9dZ
         kUwVbDpaA/u9wk0Ithb7ZCp1CB8+M+OrEeSuIWpYB1mCJ/3gRE2LsqH+OpDuWZvC8i0I
         ZvbBqZU9SI2OOGo3zZMEeI7ALKMxPjgd4w5aN6NzRxGeZ9KYHv4thjFFIBRsjCWB3j9+
         bxhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042018; x=1796646818;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+QXKwXlzqLGvgAQ3lXWWZs0nYjlw2UmgNfpDP4UiFvw=;
        b=p747DO5kBWRvANpIMhaYMtwXoeP3IBglad7p12JvDiGKcoOfMW4jdGbAezrKKCiqaX
         QZ8scJLS3XAPs4XK9j54bltf6ZKiNQuT++/7EZp+P+qa7hBoTVI9Fvav0cS+jQGxHVsi
         Rq0OUftCPBDvqZLrhq9sErXR4HuSyuufq0L1h0zVwCPjvLbCie+Kb8Z9q4W5rKLEOWpz
         2dLhAVl7p8mB1G4Gkm+5gsAeZEv2YD2v+C2ExQJBS4kKYJLuno46hY3iyZvVFwztki5t
         l8uPOiuv/WtJgaDpnprXKfIs/kCIf80S0XtpoOrC5dx+daF1S75Hm1k+1aQGAljkaMzW
         WiZg==
X-Gm-Message-State: APuU4Z9M8mEduPK93otRH8lXPC4tKtpD8Hl6O8TunNQt1DJgCFOROLBA
	zAxy7yfJgSZCPlY3JIEZbBhLdavBLUaapD4oB9Wyd5w5/mpLPIgrury45ZlwdzK5C2Ld/95iums
	VSEb36Aqv0lBLrfqlR2ewcTyzo7L8V6h5hOg35aHP75ucbUYe4+NzzSKxXTimqEWhQGWf
X-Gm-Gg: AZFdTZdhNnbORf/LOuYVMrFxRTZW+WETEbe7tiknl+H0p0rFs/RsadET7efMemdUqhY
	IlfQcmLY60j/exjaYrXGPs5vCfHYQgIk4VXqR4iHyMaGzUku8vV+0qh/J8lZ0PlTgTLYBQrIEwE
	LWjv3PwAflm9P3CllntQLNKm75cRuh+kBwdiGqPMg95vvlwMyJO9Sq/pMbNUsVvT/saYjNC0yfP
	Xc57BFEpVDOFCryR+EBF6Ji0xrq+Mez1bogaTGdDO/U6lgFw+xVQYUaSHcorzVkiCPyARUGUdn/
	/ReJYeNbzOxN90rtCmt+l1McZFBptSjSKshNn1YRxTSQ4zLt66BUgH9tc05aAyHf5QSr3RUeMY7
	R5tKNagF9LPpXEcatirEoEnN9lRIBPqA/Ztz0AJWLo/BP8+K+6N/6eWICzZZgoKtCqPZj1sU=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4818933785a.3.1796042018552;
        Mon, 30 Nov 2026 04:33:38 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr4818929685a.3.1796042018029;
        Mon, 30 Nov 2026 04:33:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm12296379a12.30.2026.11.30.04.33.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:33:37 -0800 (PST)
Message-ID: <832af89a-f40f-47c0-9d6f-897c311dcec8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:33:35 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-2-3ee862fec57a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-wlan-bt-v2-2-3ee862fec57a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXwLO0udbgoDJr
 QJibdY10aHBA196TyGQH3mNaBUcGBjdKHXhn5kKYNh1RRJPriLvm7MbyHAiJJs/SGUZE/+luwEo
 lrwBgHZWiLWsLgoDssUexclTWTEdDAiwSGOZfuSvS3KElB7Pkr9yT6gPZpyLkL7xLtmy25TQFDF
 ZvNrKgosDxH1ItUwGwxiG5Nw8/B/kxPb5S4OdxsEpjhUBXT4oLTXkT0yyeJCIdyG3york6BoWKn
 BPiOAIpvXg5hA6HlyBmc5C6M7rs/R7c9sPsbjyUZxcG9Uhapwu8jqvsjie+/tPu76mXwlV5sjWg
 eezKgBILsjI22crfVyfYWMPxeGQYyJn6gRGE9ab8+FSQVpbcKtF45slqnpj0W8HzWYgC716EKdg
 5ZGj48TnLokMvTPY0UTz0GGB/BZdKI6VH2ZIqcOzxcoq3yDajOljeJSxMHqs/P+lSkahgc8lLdp
 A4oltndJGqYM5VcyCYw==
X-Proofpoint-ORIG-GUID: h-RtIrveHvckSNAAeZFeKk_tdWWj7DEN
X-Proofpoint-GUID: h-RtIrveHvckSNAAeZFeKk_tdWWj7DEN
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6d23 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=iGBEZboIDyvWFR_Lwh8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2qIEsgMR6MjY
 W+AqDAzqDFAIdPZwvXPaoMwyParEt8WkEVls3WLGr2iH1Ncv2u9zKMqOlG2as6TEAxYP7khJDC5
 +NLKISx+ig0mLVtU+CXCikqP4lhcnXw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

On 11/25/26 11:02 AM, Yijie Yang wrote:
> Enable WCN785x Bluetooth on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/maili-mtp.dts | 35 +++++++++++++++++++++++++++++++++-
>  1 file changed, 34 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
> index 09d5ba419015..3beb1c7e9d50 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
> @@ -146,9 +146,10 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
>  	wcn7850-pmu {
>  		compatible = "qcom,wcn7850-pmu";
>  
> -		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
> +		pinctrl-0 = <&bt_default>, <&wlan_en>, <&sw_ctrl_default>;
>  		pinctrl-names = "default";
>  
> +		bt-enable-gpios = <&pmh0104_c_e0_gpios 6 GPIO_ACTIVE_HIGH>;
>  		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
>  
>  		vdd-supply = <&vreg_s1j_0p8>;
> @@ -178,6 +179,10 @@ vreg_pmu_wlmx_0p85: ldo3 {
>  				regulator-name = "vreg_pmu_wlmx_0p85";
>  			};
>  
> +			vreg_pmu_btcmx_0p85: ldo4 {
> +				regulator-name = "vreg_pmu_btcmx_0p85";
> +			};
> +
>  			vreg_pmu_rfa_0p8: ldo5 {
>  				regulator-name = "vreg_pmu_rfa_0p8";
>  			};
> @@ -872,6 +877,16 @@ led-1 {
>  };
>  
>  &pmh0104_c_e0_gpios {
> +	bt_default: bt-default-state {
> +		pins = "gpio6";
> +		function = "normal";
> +		input-disable;
> +		output-enable;
> +		output-low;

likewise

Konrad
