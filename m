Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211101;
	b=rgVkiaf2348SrpD0FB/ja7hwK6rDTm8hVVbdrKzu5sKK/4KQV3fMU58Qzj46kQgill4b
	 flSH2Wl7YLVGIYHNNtejah6bQdDDnxnax1d1pFKVXFVGR62c0jPk3f+HKhMoivFYHO6w3
	 uWFOSlDyUI8Nygx7g82FLVUrQG0lRG9AhcDg5absFTSfb5VS9VPSR38xYMeDWm9JoNpsa
	 okvz+432yfP7N2r1HHgnW+6natYFmcuDVl8AVzu/qhTdlyK4138pbV2LfmEsuIlXwF16f
	 Uq8av8l7V0wDV0jA+YdfyJXLqtuoOIZIrqbebFMCkTME0Q5EedA4F5DPHASDxyArV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
	b=Y9cNIJI1arrvt++7s/JrWDVdyp6+05E2XozBCcD6nLnBe6EVE1yAO64X2SyxnMdVnOiF
	 qT8zcEdCEb5DXIj9b5TFPC1ekGA7S5VhDQGm0X8b8+9flE/XvGpj1SMLD8psT3878NzFm
	 YPpcBdrk4CbsMXbdtWgK7cNEP8d924QZWQjU0A9z81G8YMRZ0Q1mUU14wASeVZ2OlC7nM
	 BcGoRoV+/qgmo+UqAyVQ4dz2nII5fWplxKeu+NqMN7bImd67j/5AV6T9BNsVtL94055m9
	 hrc1VQD3X72P5Hfh9RWTYtTblUUAuEEI8LDfBtY+IDXvYcrewjVXo3/T71x1pu3TvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQQXzTds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8y6ehml;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CF0606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CF0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQQXzTds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A8y6ehml
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8GZ3684741
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:31:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=; b=DQQXzTdsCjTit/RG
	ysiOLOYm3wQmus/vhuhW8gqKNuykKnO8uLE2vQUFWh1cZhjLin/fpshNuOZHVTuM
	ekXrMFUXQQogYIS5MwRIHEsRrXqCY1B5VLtB4vSpZhrlCz1Iiw6eL1HMHMdtxPYQ
	VoMD345crOK6kgeMo3NJ8H2Yd5vCzBQX014mpOM4oSsFMU78f8bP6ANUxJ5/TKM8
	PGFJjV++w4XUemAhuYz3gCfjDEt9WqdZ6jxZY6iN4KuDDQwgM55tfe9xYP8TeK/V
	BVBvumxNrlqPBTsVLTl8awXczJWT+LxzrPbvKD/mnBq+ukRjPsHzjq5M4AonDPE4
	XQHs5A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1bbmy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:31:39 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecdc7807f4so518367e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211099; x=1796815899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
        b=A8y6ehmlM+yjBqKVZu7rWFYKQc6+f6onanr9WgPkueEH9HBtv4sJ/vHkfwTIqqgJiI
         9VYb+RfJMwCZIiygy3XZ5SJehW/nUp2heX6tTeVDZT5FMmMeJN2OidbfHQWsG4u3kdsE
         9rUsTX8lCCziWY5v1szbp1IaAtwvoIXODwJtiB78Y9bB15N89Nn0pnIPwsaEKDltBxbt
         HoGRhKq6pogpuowhg5H1pufZF6goPuP0ajJb4qpq5Uo3QpFodVkbvR7YZl4HDF1ga2yC
         kTZSn98yc9lhNuuWvgFu0KmIyoGRlf25wGuJ3Htrvr22NwDGpJBOlzdv4kjzGG0jAACl
         v3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211099; x=1796815899;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aDp1+sexomWfpP1va2qpPL9wq8r3YmZsFzmh5tc8OYk=;
        b=Y9fpFxnktW+TdKkakbXo7klBWRFB6UD/scnQd1Hki91jKkfliU49dZSICKidd/QimF
         jAJCijGVycX0ulrlScSP5hVJEtTghKV4IL+p9Ecnhi4oxFIQ7mBc6GcvE8fwBRs6t/q7
         mpT33LGUBaT4Iq4aJ/SpraUoCD5yO5/flgrEqUJqD0IuVdLxof0j8NrXMAXrnZJoELvi
         MU7JC+MpaMPyha4aBH1Kxi2BTipZGVhP5oulH3EWA8ASC25VOOllz6HiCjddygvLD3ZG
         i8fIjFWE+uyx28M7Gp+Cu9grEkmS6DsMw/24m/rH4nFb/7AEHsE5Ipjsa25dvWc96mgc
         IILQ==
X-Gm-Message-State: APuU4Z+XVQxNSXeznjFYsMrRiHTc5R29R6lm3azr1nvgtbQad8Tuj+yN
	RfnzGneErd3S5wSiX4qu3LU/hYUDQx9udmpvwT/olPl677M32q6elYSVYzsuco9gh7hCW5ZhnDg
	ZgAOTH0R9XgitFLTLus76wJqIlW3IuQuYA50Re8G/Q6M3+wiFK0gaDxgHjGIKq1nE8Tih
X-Gm-Gg: AZFdTZcKDbXH0bHNDznA+0Ye8kliB2VTtfSlQfsG/oK/VrfF4FzQzcA4RwDbNe+/iwk
	XOhkFAHfRjOr8VZGvg+YG6H3qSsy7oyzWIUFf8ppUfcTzx/0yLn0w0rFPhUzSFzu9t3yOQ6L5dm
	hIEbkG6PWjSE1UhKwTKynEO2dqor9orH3lPUI6Sy4xommsavXUvNjEJim5gM4VEd5VbNmvqNgZt
	7NatqTH2ypLFKVXnFWAN2Hp9jbOQaSfm49SnBQQ5ZZV5Ep9xqy4Drr4jXY/UWzR0XARUcjztEN4
	dOZZNQkKUltuAYJeWpwIwcjLIVfddQxUAIkR8n93weo+2bJ0t7zP/sVjQroB6pPtueU6HrLi3C+
	YMgRU0UOIV6AjDTejfBaderx7+fSpMOgmHxkBB/+BMeqq7sbZLWXnhN1G+VWFZ8LiQGnRpg==
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr3424240e0c.4.1796211098965;
        Wed, 02 Dec 2026 03:31:38 -0800 (PST)
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr3424211e0c.4.1796211098479;
        Wed, 02 Dec 2026 03:31:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51f086ac2dsm418986566b.52.2026.12.02.03.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:31:37 -0800 (PST)
Message-ID: <d7d22aae-8bf7-4f52-9485-935a23f83c7a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:31:35 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: add ASUS Vivobook S16 S3607QA
 (X1P42100)
To: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261120201127.90969-1-ingo.kubbilun@gmail.com>
 <20261120201127.90969-3-ingo.kubbilun@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120201127.90969-3-ingo.kubbilun@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: brxtGjgbFY2uYqD-xcuEQ0PnhrFFeTGH
X-Proofpoint-ORIG-GUID: brxtGjgbFY2uYqD-xcuEQ0PnhrFFeTGH
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b10019b cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=xjA7lJlrT2f6JzBKt_8A:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXzW1di748jWDE
 nuzFUHZzcx8/FSTHCE+T/xPI0WfPtRd+oMSyHLD8KuvYzakcOn0121OS/9k7aa+DrDD7IgmaB6r
 wy0Tan4GG5FZzHXAhx2FMHm4kDfSNx1Vd5WuVAGdGmC2v/DhTGvDBzV0qyg2hrqyrlQbIItFDVX
 sZmFciuE8GPeWaQ9xZ0ve6ORsySCX6iQ/DnGTcFowRNXO2sJgyH/3i2DeAU3GHN7Y+Q7jZjoEJr
 lypZyIZ/xQAaeKva6pKAU8XO9TW5PlkjTxTfRwQr+XFJt5MuWo1eqqcVdhStiHidZWrWS5dJGLc
 axxtIuOR5EPCS5jVjv40qZQMIwDxbSa5vE3poxeelnwRWZT8m3BQrIwBIzAkg+fsE56Hn0pcaF5
 TRRDSfqs9iRQKdBlT0TcwNK1s2MDQAaUqJ9Sc5Noe52GowgpXVPCVD2qXPwX7kknPnQpdwsOubL
 vgUfALDjlZzjh4b7ZXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfXwv0zio5ED4NX
 yH+8DOSDCxS/5ceIecitKhjH7jmFtKKd5XfVCvoaCCE7pNFv587aGp4DHOQM8BBbo1bBp/2aqIl
 SXSav2JgNahMzTMD4jA6Zph4+nUpUho=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On 11/20/26 9:10 PM, Ingo A. Kubbilun wrote:
> Add the device tree for the ASUS Vivobook S 16 S3607QA, a 16" laptop
> based on the Snapdragon X X1-26-100 (X1P42100, Purwa): BOE eDP panel
> with PMIC PWM backlight, Adreno X1-45, WCN6855 NFA765 Wi-Fi/BT,
> 2x WSA8845 speakers and a WCD9385 headset codec, NVMe, USB-A, USB-C
> and HDMI.

[...]

> +		/* ACPI ADSP.ADCM.AUCD: TLMM 191 */

Let's remove all the ACPI reference comments


> +	/*
> +	 * TODO: These two regulators are actually part of the removable M.2
> +	 * card and not the CRD mainboard. Need to describe this differently.
> +	 * Functionally it works correctly, because all we need to do is to
> +	 * turn on the actual 3.3V supply above.
> +	 */

There's a binding for that nowadays, see e.g. the Glymur DTs

[...]

> +	/*
> +	 * Topology: qcom/x1e80100/X1P42100-ASUS-Vivobook-S16-tplg.bin
> +	 * (link it to ASUSTeK/zenbook-a14/X1E80100-ASUS-Zenbook-A14-tplg.bin)

Please file a PR to the topology repo for that to be done
automatically and remove this comment

[...]

> +	/* EC @ 0x76 (ACPI UMPC), EC aux @ 0x5b (ACPI SL5B) */

This potentially sounds like drivers/platform/arm64/asus-glymur-ec.c?

[...]

> +&mdss_dp3 {
> +	/delete-property/ #sound-dai-cells;
> +
> +	pinctrl-0 = <&edp0_hpd_default>;
> +	pinctrl-names = "default";
> +
> +	status = "okay";
> +
> +	aux-bus {
> +		/*
> +		 * 16" 2560x1600 IPS LCD. ACPI only carries a generic panel
> +		 * profile (timings from EDID), so use the generic eDP panel.
> +		 */

This is fine, edp-panel will pick up all the data necessary through EDID


> +&tlmm {
> +	gpio-reserved-ranges = <34 2>, /* Unused */
> +			       <44 4>, /* SPI (TPM) */
> +			       <65 1>, /* EC reset */
> +			       <238 1>; /* UFS Reset */
> +
> +	edp_reg_en: edp-reg-en-state {
> +		pins = "gpio70";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +	};
> +
> +	us_euro_hs_sel: us-euro-hs-sel-state {
> +		pins = "gpio68";

Let's keep these sorted by the pin index

> +		function = "gpio";
> +		bias-pull-down;
> +		drive-strength = <2>;
> +	};
> +
> +	wcd_default: wcd-reset-n-active-state {
> +		pins = "gpio191";
> +		function = "gpio";
> +		drive-strength = <16>;
> +		bias-disable;
> +		output-low;

Drop output-foo on TLMM pins, the driver will set the correct state

[...]

> +/*
> + * CPU thermal throttling. hamoa.dtsi only has 115 C critical trips for the
> + * CPU zones, so under sustained load (e.g. make -j8) the SoC ran into the
> + * hardware/EC protection and powered off abruptly. Add a passive trip at
> + * 90 C that lets the thermal core reduce the cluster frequency (scmi-cpufreq
> + * cooling devices), like the GPU zones already do at 95 C.
> + */
> +&{/thermal-zones/cpu0-0-top-thermal} {

This is the worst way to reference nodes. Add a label and refer to
it directly.

Konrad
