Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208186;
	b=y2lYJ6qyETgAutA6P075Ie/hCXVrUh0nX1B7y2Cqn0TFAhagfc1HKJxSQATy31dBvv40
	 ODncX4M3lEnBs2Pd2qCVSaldOqLHMaN9QfbUip548AVFix/phs3saPcDdANJnC9Yc32fp
	 SKrfOxPDVUc8bl70Dl+WxhXZx+eL8Qtky6aRGMkSExwZ/j08o7Q7NMHcttDuWXcku3CIO
	 lfKkfr7qkZwkVxTRqg4zllcno4zQD1x3Sh/wmv+z/tI138WzBAf5qenwh8OwnoDyh0Xzk
	 b1kafxpqMaNzOV48nSf/Sq9Erda71uMjIAVjn23jnwkek/l6SaXIO8Z5WStz1FFVrfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
	b=Ne125SeuIkGI4wQbuTyGzNis8ZT2FfSz3Vf6kMO9th55xNL60o5Nn6sSkJXc/tJBGQ+X
	 7NNWN/eYBBbvAf8qMOYReEdORmIdZ6xxqQGK5W4Gf8jc2Na5oP0+q9z+9Hrj1jgqQ4yQu
	 sXnIiEK4oQHyGO9ZjxJgT/OQykRoO/9/1HNL+v9Mxp9hTCHj/979BzePAu7yrcM8lQGyF
	 d+kq7kstvR+MkesnPWXL4/EKMMN0Lz5ufOUHsucOQpdgGNniEU3d5oFuxc0hqzSyJcvHP
	 IqZinzFJf25NBZprmoBqMYSvISXwe+pa8hlYrIfCut1d/kxFs2lmnoY4YEEXDBGSuzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4OEEJaY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjnDbE9a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1820606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1820606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4OEEJaY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjnDbE9a
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pB3F3684840
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=; b=I4OEEJaYW+7NJrJY
	i/Z4LRDsugZuBkgXxvJeEddmsSVJ9Cy/H9Hf4ZQrZCVvm/tHgBrI5oKxRo6yYlho
	BjEAos43IOcWYQtma9GJXg5bxT2SpIpsnQARvWQ6MBm/wn5Lil1Sqz9KIh7ZDD1R
	/xmFj+aZOCE+kN95/lq3lA8NwTjDEAHTUVA/xWsSg/2fve8wNF6DMVNYrK7OpYXk
	u8N/lrCIpBJp1Fd6I9R2ziakA88iV0rlC4JgvTTLboIlPJ9ZhftRkWXvRriTYcFF
	W4xMpR0llT2rq4LszJF6wyZuDcyGpXoxVoHf7tqeGFEBWZLGxwxLcwJKwrwVqG/7
	/cx4jA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b5ua-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:43:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495f7e03b9so130607585a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796208182; x=1796812982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
        b=cjnDbE9aUdt307JgSxu5OxPYzZ9xSYy8OzUB2Kc8+ifGMefVUj4kNHCrni3Td+s/lv
         VzkIooAL36+d8u0skqPB2GsaE/8Qvt9xZWtS1p6qdfKKifuNQ19EuC6mB7B0wVPY4cI8
         /xfj2W6nVBSPggadSVx1IjkTKJAEqc/uQLjR1kj/a+a8QMwYylWc9COV8WjqxP63at4C
         BauLvXP8exBO7PV4BivTn5eq8WjfXRGbiRmUcWtJl/LnwspwcQE8kxbtfi/vFeG8xw7G
         7anMAEfzMSfBi3wpid237hpfctxdMLG3wOIaaGFSeLU/fDi/dp8ROVwt7pnag365HsKS
         ZNCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796208182; x=1796812982;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLXSrJtksKFsxsSn5RkfvDf+iyVVqLvDlpGnF4z6GVI=;
        b=xVjwJo0OgNYU71c2y/Io8YVnEcWtJRsA/+XkkHaLKDHNOh1dOwnzLusc55Xu8ASiHT
         qh9/hJeLpCuAwK5QrIAF8LsuGXOys4PyhcqRRmvEZzgwTbQUHFBMRVp/tUPIEAjHAHbE
         d2rXNwrwk8BAknizYp3j0h9GZIairw26g1/ckUfXQbF2IWcJh92T3sMZBm8oT57F61cQ
         KBBrrHScVv0TmjPySUErxB65DjcA3bb46QMXBsoTzb9JIBVzcwaxswYX/uZO/B9+b34j
         nQBOg+4+15cm3V9hiLeWXo6VKhu/L/3aB2MQr4XShIAigeaTSHuCyg+69o7PcSE8YWFB
         +44A==
X-Forwarded-Encrypted: i=1; AL+hErHnaFakmwLfEpNEvvr2lFvUO+OMcOj0rwHF0JHOBOQgDz1p2oz1nnZC8qbuFxFgIweP8Oxy3k0amJ/XCa2J@vger.kernel.org
X-Gm-Message-State: APuU4Z+QNbOYUV95StdvYUR3ZEMrNHfGAsvxfR/0uGGPDj8W+a8DQDWl
	wI7PR8ZsJQk43VaMkE4HIKh0hAFd7LeuPG9deRHTQCcVcF/EOKReUcZ6G8pVqCdmBJqWRB9wO+1
	ZEIQfBfoqRymxHdazgA+sYSV5BRPY9DOwtmRwfu0uno8yNkuWaOhF9bqlNPncCnqsaqae
X-Gm-Gg: AZFdTZftD6Qgkbh94AGaLCsLv9tvjd61TphVuYzFBGnrubB2yLKVnIlMDabtqwqjqqF
	Z0eEcov385nWG+yKCVLM67k9Q8XKbljyqQNjYr534KqIphlIGYuVSXM4TFzaMDQNc6/R9hemA7T
	8Z5mD//sqdL8VwYIWfFf4McylsafzvHI59gnwkYw89vAK9LNTaVwGKteNI+byWhxXjTWIYjuwWa
	DyYRFhPFMUSu8wxu/NKFL6sqcNDyFSqUnb9EgCjbanzldkMg56dG47B90ehhwu82Ehnn8R5UB7L
	JRaRC41ujZ0xFQQtJ50qY5GDV1/X+G5e+64J6Z83elZ7v2bE14IzZrPQT2GW3UF8hMsfgpHQL7B
	KKlmwLLCV26ljo6/Ss7uvjcnmvfM+n9MnrdVb87q6O+DN8f+QBGY9up6IJMzN8ymG7qnwTw==
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7052863885a.6.1796208181965;
        Wed, 02 Dec 2026 02:43:01 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr7052859685a.6.1796208181386;
        Wed, 02 Dec 2026 02:43:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1334874666b.19.2026.12.02.02.42.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:43:00 -0800 (PST)
Message-ID: <42a4b218-f55b-4e36-8ca5-efe534f4eba4@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:42:57 +0100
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
Subject: Re: [PATCH v4] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-mahua-surface-laptop-v4-1-b6ceb31303fd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 18XsqBP_xrF0IFcR2seBUU5sALGfAUG4
X-Proofpoint-ORIG-GUID: 18XsqBP_xrF0IFcR2seBUU5sALGfAUG4
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0ff636 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Q_VWtdgGr52IKfSHvuwA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX5SWrn+wLYhyH
 UIpkdKJECsr9/rLGaVrf7+vFo+ZNxBsWcUVv9d/R+ILS6aNb2/yckeA2zD7mdNEAfq0jh9x3D97
 hSjJcCMIpspicmhUBpX6LhbcQbrdZnxK3gH0lc9o9cxGJzx0l+3Bu31SOTcvSLN0c7c0fwidDrn
 E423zelHUjjTz3TVmUrkH+KcVPwWJnUHfOQs56FAaiu02tZBbifj2o4qQxF0UT3GudhN1+3RxXm
 GQ1qoPhZQ0Y8X/bJ0p+oDfRiYfbv31CI2uW+u2/LX+FiofBos8VRtw4Twec15mnvWXk2zVx7Pe9
 psCnYWn3rlEjWEMdKdaXtDINwh+DdlCynssEqluYbDkQxu+AZ0YzQZ2Jn/eKOeJIt2kRGPbHYH4
 PThpYfi4mxbYDNcI/aDGUYcs2mYblB37wx9MQ5FhqsS6r4QixD9dfcYWDUf+tfeGdqYEvzzsIe+
 GGpZWqIPs3/ki1nUkBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MiBTYWx0ZWRfX+R+ZEa/Wpub8
 HMOTMHtIWMe5SrbkHzya5gBWkdUuKmQZ39ofnV+kFe3V2R7/PuEiFZHyiAgG9WhLyPttnU4mKTS
 n33kjFRJvTitrE08n7mfXRe+ItSZObM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020042

On 11/30/26 7:58 AM, Gopikrishna Garmidi wrote:
> Add support for the Microsoft Surface Laptop 13.8" 8th Edition, which is
> built on the Mahua SoC. Most of the board follows the Qualcomm reference
> design. The keyboard, fan and platform profile sit behind the Surface
> Aggregator Module on uart22, same as on the Surface Laptop 7.
> 
> What works:
> - internal eDP panel (link capped at HBR, see below)
> - both USB-C ports, data and charging
> - USB multiport controller behind the two PTN3222 eUSB2 redrivers
> - Wi-Fi and Bluetooth (WCN7850)
> - speakers (2x WSA8845) and the two DMICs
> - NVMe
> - keyboard, fan and platform profile via SAM
> - touchpad and touchscreen (HID over I2C)
> - lid switch
> - GPU and GMU

[...]


> +	model = "Microsoft Surface Laptop 8th Edition (13.8 inch)";
> +	compatible = "microsoft,surface-laptop-8-13p8", "qcom,mahua";

An LLM flagged this discrepancy in the SSAM driver:

drivers/platform/surface/surface_aggregator_registry.c
521:    { .compatible = "microsoft,surface-laptop-8-13in", (void *)ssam_node_group_sl7 },

[...]

> +	sound {
> +		compatible = "qcom,glymur-sndcard";
> +		model = "Microsoft-Surface-Laptop-8-13p8";
> +		audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
> +				"SpkrRight IN", "WSA WSA_SPK2 OUT",
> +				"VA DMIC0", "vdd-micb",
> +				"VA DMIC1", "vdd-micb";
> +
> +		wsa-dai-link {
> +			link-name = "WSA Playback";
> +
> +			cpu {
> +				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
> +			};
> +
> +			codec {

'co'dec < 'cp'u

and the link nodes should be sorted too

[...]

> +&rpmh_vregs_b_e0 {
> +	vreg_bob1_e0: bob1 {

Some of these regulators are needlessly redefined vs glymur-cob
+ the label diverges from there

[...]

> +&vreg_l7b0 {
> +	regulator-min-microvolt = <2790000>;
> +	regulator-max-microvolt = <2792000>;
> +};
> +
> +&vreg_l1c1 {
> +	regulator-min-microvolt = <832000>;
> +	regulator-max-microvolt = <832000>;
> +};

And most of these overrides are probably invalid (or neutered by
something else in the chain, as PHY voltages are preset for a SoC)
- see the consolidation commit

[...]


> +&tlmm {
> +	gpio-reserved-ranges = <4 4>,  /* EC TZ Secure I3C */
> +			       <10 2>, /* OOB UART */
> +			       <44 4>; /* Security SPI (TPM) */
> +
> +	edp_bl_en: edp-bl-en-state {
> +		pins = "gpio18";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";

Please keep the TLMM subnodes sorted by pin idx

Konrad
