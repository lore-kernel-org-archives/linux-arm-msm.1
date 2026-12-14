Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248738;
	b=x0qhSqG+PKyexqDW/QE0715n/BTdhoMLLxQi4YnTk0R8TLAb9tTtvwFfTYWIZtmKrZXe
	 HL3wRbjRHpMSkFuNL/G1sT7Bfc9iTDhjK1AmiMEdOUe6zuETiF7WKhme2rWY9d4TOF7MI
	 997DvL8QWGBPvfnAJgwx8WVvCQZmrXrq7jRjQx/XeZnSbl6zqGY2R6BkIGO3ZySPYmnqA
	 3g87/mEqAmJv5fLYNu7vgERdXt7ir7rL69uwZMYgcwYSPs/HcO1cg3f85O76YqGi5CNwg
	 VzyN9ebzjLapcSy8WOd800NCAo4L7xJAZt2qNq3RbKFywN0FgVLkIANcqidR1YRMWXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kng/WKLm19YuwBGWSTMKUha39BmouLoSa8dnYK+bdBM=;
	b=dOWpiUgmFbfNVXF50jtftgSWmPWVKMQurt5XJPhfHh4IOPdJpXKqwSFjsmhPIaMq0eTT
	 tlzVc9JA/WfqMKeHf2lTTyqUlgYQ+N9IV48qt88TDngVCOjPFuylQrvtrdBrBhlu1UydO
	 IQmPUtolWN4eljXC1CAKoAOK9ZpyLlaJXFUz0CXx7grfH6AVtdeFZ1y1Sdtqm4aJ9MkLF
	 h+D0Cdb09UhPW4BWQq+grAh5tNSq+9LGVAXmNGRaFT794hzltGT/oYJthTwOFTok20BQw
	 WQB+yBwrHQdxBXzfSnH3BwElVOm79QH3dvdP/qLoBH4eH/ZgIxg1O5hrQt/97YoymIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="CMjf/2Q8";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwvQy3hu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8A8606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:45:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMjf/2Q8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GwvQy3hu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHqWr2785448
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:45:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kng/WKLm19YuwBGWSTMKUha39BmouLoSa8dnYK+bdBM=; b=CMjf/2Q8T4wDdE5v
	MjlPQfeFqvL+0yNLWGuwv8uHmbUoyRe/CQHgrIluTyiD8tAprS11iFWoYUCZNlzQ
	vpaEVAe8uShXrqNYNV/Vs3Pto3ONSoDTB2ExQCvKPexex8O2s42pJ3ijAFBHOs8R
	+l0QhFBatZdU7r3O/gODGWm7/89qzJX+ohtsg+NnBlhJnJ32+Zpzt/IVqBBmotmA
	xioNupsrLCJQbPKrJpJfvdIgOrnPpWLv6aUmNS+UVKGLzNIQK8+gw/q8hcWmgbQM
	s8hvqlvBQsaJIxwAjzA2tycbtMaJYQzlTRduVZVh94xa/wIYWrAD0gKP5mgNNILX
	WZXaFA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gsbgt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:45:36 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so11204601cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797248736; x=1797853536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kng/WKLm19YuwBGWSTMKUha39BmouLoSa8dnYK+bdBM=;
        b=GwvQy3hulgAZF0K8q9Y2SWXgzYSV9Bazerr6ui3pUlrBQnU52dydZkfoJSKvJY+8TC
         OiRNOWty2R4CjhUtkibiSONkXOI8R48UUi8ROb/IDSVbWXanHTR6rORqwMbgs7ODUCRJ
         ut5MbFqfTGc6eY3TzxkPe8TsvUrvB03DKEc1jDrLInbiv6LMR0q4/LvWy1NS0pIGIxie
         SfmuEiCuzQW6x79/IW/yUzp2N0RCjAuqytP6cAvxAQe+LBCGSz6qOcn2XmNyAz0B/Wiw
         H0MkgPM0LRiYFlLg5uIPkfuegqB+JrTlkUSp8fkWKau5bcaCWcsY9MWJWm5CF1HhBqWS
         ckog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248736; x=1797853536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kng/WKLm19YuwBGWSTMKUha39BmouLoSa8dnYK+bdBM=;
        b=EDxJgBk/9OGqeNa0g+ljUg/DhEuuWSG+eBAAqngSZZSiuuoRPvyesuxvtcI79bOymO
         7ice8l1dVUSSu3rVWuo7rCSLrn+IsxuMARSyJZJWJM/SluSKVsd1rYEpE3w3du0YpAQo
         bjwyKFXloOTU7em31qswsrQIXhZOicaijFkG7jWywIwHyyaoCo81/lIsO3vIxzUg2Px2
         tl3UWVZHVYa09lDsZ79+5uCEDYoZXKZxZe/vpOpUUoDsELUVsjGpDtIOvHyQDcUr8Ct3
         1HCrfarHVfT1YxyCEpnmvlC6BZcorW/Lb4YSGvzNLeYSDLqVDzdJm+V8pMfRijS9mQxQ
         y8hw==
X-Gm-Message-State: APuU4Z9klO012SmzJudjMFkkNazKfBvH9GrjmRmvfYIdBmuVdEj6sfyq
	NKLfcsm0Pfa7CMr5cC9YesuQeUlROocPktwyXNUhXbAaNMvKlaphvTTRlOgy6pVV6cBr5I2wNPW
	P+OA52m11/QZWl9zJz14DLCh3CgaGDrdJfgzDWxpV2PkkfYutb7CQPpzjffoLupB+Wg7c
X-Gm-Gg: AZFdTZc6oYYZlvlaPLnvT/WC4nw3aYXE0/cy2p7dDen8ADgn3dP7oc6mHSidaBp98sm
	MgOj/TyA/U9/i3mlJHhxCew6Iykbo7Aoun9cHWKzEkgXI1PL9+yHVPsbXiTumGrzRkV9pYii4jN
	oINbAvTKG+RcpzYt0D3aEWJ3lCHaCHzC5BWDNX7ig1j3eoDk5h7+SMBo02w/p6sO4R/pEEJfgAE
	dWwq1oH2lXnUjwbSIRfZNYUjWzCd7rHNZ/SCW3ujOgPPkMpxGkTEQfDwIKMAUv4T8/Upz/ZfXUM
	jzNoogDzVV6WPiMFdnaiZbeEYUWI3kETqU+Mmu/O+yTb87EXGBVBjGabbtdMX0Yg+QKlByxoMf9
	XkdyRVAr2RFzZIxSV+o/r8SegAyL4Y7+HC+bCj3eCRfX6hX+Cy/znqBBHsVN+8gSrET5CTLk=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr171221091cf.4.1797248735848;
        Mon, 14 Dec 2026 03:45:35 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr171220351cf.4.1797248734954;
        Mon, 14 Dec 2026 03:45:34 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601789332sm168242566b.21.2026.12.14.03.45.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:45:34 -0800 (PST)
Message-ID: <31c132ec-ba58-40f1-ad48-b574b5bf705a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:45:31 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Add dts for HP EliteBook 6 G1q
To: juerg.haefliger@canonical.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261013-add-elitebook-6-dts-v1-0-f22e67fc7f9d@canonical.com>
 <20261013-add-elitebook-6-dts-v1-2-f22e67fc7f9d@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261013-add-elitebook-6-dts-v1-2-f22e67fc7f9d@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX9SFfO3/oy09M
 eq9l2DHM2+k0zGbTFxaOxKYlnN7nnJ5xQ10gzYKNEoQNxahV8ynzCq656lg5vRY1julNdMPAuU1
 MDQ69hKEaU3va4eD9tCezR1nQQlzayXwygG8wnbFteGzqU/9OYxoMbX1D3piePsC2L8XGQpJ/tI
 ZoA5cDiatTVo5Y/RW+epCN9IZaV+wyr/s4eyWZLoesC1QCVf4VaYFNLZE0Q2arFyMYclY93E1ut
 ijimr6yKQBEuJgQ8UDYMNbdLTp7zJIffktVjBvuXihb4khai6Lb06gQ6hgI1PaJozMup10QpRXn
 3EwHjWAc2NGR4unK1DATGZrM2WAepiDwsG34HP44VZdWAc95tkJrVeHixR4rmiqZ38E+SV8iMul
 JtFi7gwjDkkbxn4piMZ6V0K1hnc7xmx/vBIlpM1sc/0kWeUiFtoktxUZkbXC43O7vgQVKjrp4RD
 IG3YsDW120TqavT4lEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX+Klo6HKv4RU/
 3rDiyVX6vaqNlmEC7+bT5m+iFdZN3UVq0fd+h5UbPB/qeFAXnbFbXyDires0m6IfO/RT0ocxhER
 XhX+jmTWy27Lmirler+KO5II0gzc4Rk=
X-Proofpoint-ORIG-GUID: KQzsGkdPyUQ5EIwIFj0ch2Dga80MO66l
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fd6e0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=DfNHnWVPAAAA:8 a=Eougv053YINe8P4AuLIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-GUID: KQzsGkdPyUQ5EIwIFj0ch2Dga80MO66l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140046

On 10/13/26 4:40 PM, Juerg Haefliger via B4 Relay wrote:
> From: Juerg Haefliger <juerg.haefliger@canonical.com>
> 
> Add initial support for the HP EliteBook 6 G1q. This particular model is
> based on the Qualcomm Snapdragon X1P42100 SoC and sports a touchscreen,
> 5MP IR camera, WCN785x Wifi/BT, fingerprint reader, Ethernet NIC and WWAN
> modem.

[...]

> 
> The new dtsi is based on the existing x1-hp-omnibook-x14.dtsi with:
> - added declarations to support the additional base board components of
>   the EliteBook, namely an integrated fingerprint reader, Ethernet NIC
>   and HDMI-A port.
> - removed touchscreen and Wifi declarations which are optional and belong
>   in the model dts.

[...]

> Assisted-by: LLM

Please drop this tag for the resubmission, it's now deprecated

[...]


> +	/*
> +	 * TODO: These two regulators are actually part of the removable M.2
> +	 * card and not the CRD mainboard. Need to describe this differently.
> +	 * Functionally it works correctly, because all we need to do is to
> +	 * turn on the actual 3.3V supply above.

This is now very much possible, please follow the example found in Glymur
DTs

[...]


> +	sound: sound {
> +		compatible = "qcom,x1e80100-sndcard";
> +		model = "X1E80100-HP-ELITEBOOK-6-G1Q";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"IN1_HPHL", "HPHL_OUT",
> +				"IN2_HPHR", "HPHR_OUT",
> +				"AMIC2", "MIC BIAS2",
> +				"TX SWR_INPUT1", "ADC2_OUTPUT",
> +				"VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb",
> +				"VA DMIC2", "vdd-micb",
> +				"VA DMIC3", "vdd-micb";
> +
> +		wcd-playback-dai-link {
> +			link-name = "WCD Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai RX_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {

'co'dec < 'cp'u, please reorder

[...]



> +&i2c0 {
> +	clock-frequency = <400000>;
> +
> +	status = "okay";
> +
> +	keyboard@3a {

Nodes which have a unit address should generally be sorted by it,
within their scope. Please do so.

https://docs.kernel.org/devicetree/bindings/dts-coding-style.html

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <34 2>, /* Unused */
> +			       <44 4>, /* SPI (TPM) */
> +			       <65 1>, /* EC reset */
> +			       <72 2>, /* Secure EC I2C connection (?) */
> +			       <238 1>; /* UFS Reset */
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";

And the pin state nodes make most sense to be sorted by the pin index


> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
> +	eusb3_reset_n: eusb3-reset-n-state {
> +		pins = "gpio6";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +		output-low;

Drop, the driver will assert that pin for you. Also for
other occurences of output-foo.


> +++ b/arch/arm64/boot/dts/qcom/x1p42100-hp-elitebook-6-g1q.dts
> @@ -0,0 +1,246 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +
> +/dts-v1/;
> +
> +#include "purwa.dtsi"
> +#include "hamoa-pmics.dtsi"
> +#include "x1-hp-elitebook-6-g1q.dtsi"
> +
> +/delete-node/ &pmc8380_6;
> +/delete-node/ &pmc8380_6_thermal;
> +/delete-node/ &pmc8380_6_die_temp;
> +
> +/ {
> +	model = "HP EliteBook 6 G1q 14 inch Notebook Next Gen AI PC";

I believe we can end this at "inch"..

I'm not sure I understand the split between the DTS and DTSI here..
You put some things that would rather seem variant-independent in
the DTS (like wifi/bt and touchpad) 

Konrad
