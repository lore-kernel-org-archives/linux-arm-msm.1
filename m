Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642632;
	b=PEoZOYBuTvUaaaxBQmx30DX4vRklNTd7NhxM5dDtB0k36r8veXjtNNTJZvtWAdxBAk4d
	 JcmR6zJSneg5WLGQDvdg31eKLQ5x9x3xra9mtQBekkwm7Y/dzijqrfZ/z7Iui5kRtEXHa
	 clh7O9WW2pzS7Icwqxtjat1HvWpqtZVsrPf2M6/b+KVnTXO8hLHuoawsVUfpSS04TPoDs
	 W8HOopw0hZYD46UmS+XU6Uy7ZA/UZkywCAu9dKS1aG+rYpEXiBKWVHKW7+17y/HENDHCX
	 TzBVYPBKtBp+c8nFH9vWSQ/zB97kHV2D8jDQCurtdjlneUCdLLk4YiTEM6qN5z9AgkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
	b=ln3xOqu72feQAWFo4JHnjGiVytMW7rw49d6KMJy4mbrV6IqlDi1JDIs6L302aM+2krKp
	 pdUYQ4zK9ETWbKyMBJFPVY4nLiqOCGBU+ReSUqgXizASSgV2Jq1AUcSzqAJXOsna8pZ3H
	 1W9PzUvmCgRdKZkhDgIjOgGrG/TD9ktzURI+AlUvMUD+dXx4rMhRIA8vGa9yBYFDCb/+E
	 bKMtLY+BICOrmp2MYZoyXjYz84cdTEk9e5quOi4DmTLntnWeisE1OBDSU20MQ71F8+Wys
	 QHlWRS1f35StaPp9nqdbZqeWjBEZ+/Rk9ULn/Fdzj6MUkhr/D04id3wPp4QPM4d3cWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BJWs/bi1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426FD606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 11:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdnpZlP8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJWs/bi1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AsJdc2889375
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 11:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=; b=LdnpZlP8Km/5kHtl
	wRjxlV6oAgs5Tq4O+vdKMMjwRUr/GFR98JI4XBG/QulBrOJdW1fe7mm4J5YHgo3K
	/F0673yD+lCLuVvy0t7SkQhOs59IHll68oaohNMt/R9AT9GsFhSdsID4DQIIMOIx
	3H21ymD8aAIpzC/HH546CHcAV/r1PqjYmOY6SrdMv9cgn2jXwWiMtpAPCezN6dKd
	liFNYuXn+nfWKyih3hf7n/Dz8mk1v8zyMqh2gM0xHB6zf4U4uUkWPju779/Y52AL
	Sh0az2Mcz4tKU83ijWG/H5+e28j0rPENwC2AfbRaIdQsr78VGyRIHIMUSyKSNfLG
	3muYEQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf4035j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 11:23:51 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1e7e3d078so22131325ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796642631; x=1797247431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=BJWs/bi1cqJsCsDY1726OFJycILdSL5YEMRrfQ5ZBHLKGzucQH0GuRUM4Db67Rw1rU
         oIc0OEVUfUa5BYkKub+ON3/xKr9gDjhGXIXXbuURx0kwftIqezx92AgumXy91m+I47mr
         NbaDG1glElzcgBvuXhyo1WKVquHDL5jgzmP/X0Uon1GiwoYvx7JFQs77PWRHVcWX6TbH
         WImSc3p+6+fe7QXKWkXgzKgALkjEeGr7pYGZqNL9oAXybrkT0z6YgcekVf0uVWztJEu1
         TcDLclnO+j4DE1I7AZCf6jxF1qzSzy4X9Wc5IftkUDoA2z2/a95tGiD61PaJqdufqIPQ
         /nbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796642631; x=1797247431;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8/vQtfHFK627nGiO10lwlAFFkdMVKFWQ9TCroTCCjI=;
        b=JabS07eIGm7LV+O9/aUYW/cn+qN0uHn4oayUIvUfV1NyQrH+SwLcyYw63RIYvOBWZW
         Jtsllem0i7KXGs9mszln8p5N5YrbDcjfs3s4uVSb/Gj0xsTwAoG0K0gVxA7UmSRYxQCf
         KZryjbVU8NHGKSkd7pabwx9ZBlJI9duVulNJGeEqCY3+YCBYOGzVE7kJX1KIfYFWsSFJ
         I4ctL0wDN9NE6FNiWil0b7ypwxBx6bG0fjYv3YNeaefHJKWL4OvdaiTtGOxr0WQe1Bei
         Y0TKbBThiO1VMV24EtHT10TekIHkd+QOsp4YpL70uqSMOdVduoWuA17n3eZ+Vf47t5b5
         7gaQ==
X-Forwarded-Encrypted: i=1; AL+hErEHTpxweRT0aBDxUoXqNdAbB3a/NwlXA/vu1EIkxAsGrPZXk179NJ2WaHnbxY7ctrH/fldDIJTmqAP1F3kW@vger.kernel.org
X-Gm-Message-State: AB4q+uGAe1+FNbsAMkoj7TdOOHfnIOhxzyycN0hBuuppbzwT6DZKdkoz
	Uq7tUFKH1KLe5EhlXd+IRiDO/xwyxpzNbc3Au4SC15nqCBukLXaSJ6FBS3a0SOETGarj1wCOXjO
	pgqXOYadOBIObm0pacTqizWpkgp10J9WZ0BbqUyPWZrYvlbB1KVspkBSDtks8ilX0mnuY
X-Gm-Gg: AZFdTZfpF4EaaF7vbfon6+JIfLiR4TY3eFT6v7g3zzAL/Qx1RxW6Fsqh+OtpnvG/jJd
	csLalASAgAzIbv9TbP2iKbXcHCoNFrFFlkJW2jd4YgktD4fAGStCZETa8xjQkHPcrWs2uEyYYL3
	uBDACtn094xbG7QlEWdnGBsAFuuUFPzsCtXZWck7xEtmb6KBIbq0Oh5oUxgwNlwwYntDDc8V0ta
	WOl0khYsRTaJGwfGrFRLNd+1MslnJPZlepRJajSuY9nwsHbJJzf7gbZgF5+zDZPiam5zoaQgoef
	doJZTLWTCiIEsJVpysHUYZdXIew9Bxlw1w1yK0GAZcGdb3ukmv5fu+OfH8vex/YYsnyYDW+tezz
	zEbSGWqDM1YdH1cLZNZsxl3lXwIaiYm5KpFxLWJV/bDAPF1eWlPkv7mFtf2W8dP6fFiNVC+Hd4z
	F7MmMulMLfyg==
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107714055ad.56.1796642630733;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a17:903:8cc:b0:2f0:e841:2e62 with SMTP id d9443c01a7336-2f1ba219ce2mr107713865ad.56.1796642630262;
        Mon, 07 Dec 2026 03:23:50 -0800 (PST)
Received: from [10.218.21.154] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa381sm48351645ad.14.2026.12.07.03.23.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:23:49 -0800 (PST)
Message-ID: <388c086f-4d92-4300-95ef-a2db4b65f284@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:53:43 +0530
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
Subject: Re: [PATCH v8 5/9] ASoC: qcom: lpass-va-macro: Add SoundWire
 microphone support
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
References: <20261201-add_shikra_support-v8-0-5e56d0ad3810@oss.qualcomm.com>
 <20261201-add_shikra_support-v8-5-5e56d0ad3810@oss.qualcomm.com>
 <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <179640753686.164407.6765071033595737899.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: wjz_To55EbOf_0yx4UA__nyfr_eJtw5A
X-Proofpoint-GUID: wjz_To55EbOf_0yx4UA__nyfr_eJtw5A
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b169747 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=DXxPkaFuUzSoxxUtQIkA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfX4Up4+IoomN4a
 RlxZOvD19hcaWCmVLTBSFyeTkrE1hbd9ZPieQvvRz8Ok98PL92WulMpN1aBBX8zpKnlC8NSQwGf
 D4/pvWMDFHfoATVYogTJjQB1KX4x7uM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzNSBTYWx0ZWRfXxYufsggs/8Ej
 HCc9GO5wU1JsuJcMX/MmWKCgD+xGNWNXeFujzmDam6ZjheBvgRhqk81Ie83BfDY5bhjlfeXEVdi
 knfdEK32o5nXtHkelZk86vNX+n57lpIV2WtIKoDlUcnZn4/kUu+zlbRfsgEUqA+l407q6hwVeDp
 CLF04WpBzPXMQiJd92niwQS3/EkV7M1EJgeTHfovCDSM2Zc+zwuOX97a2XD3hZ27QlBDXNxo9FL
 JBa45nwXfaafPPkSSXx4TOUHzh85hncBVuq/cLA7mmxHLQ4OBxSkgdwxRRPe9Bs40ui7S5dLXUs
 wRSkoPRvlBI6zEf6mKLcZhp05SfPWn8/DVWs143eO1jHX1bT5SeQPRU0ddeY93Itfj3zeF5Oubr
 /NYs8RdJjRUc2vb9lpVO6WT3QgQr+P+G6m3Z+fLBwLge2kEss5rb8fIw8Hj4+rrDkwLiGLuXDPq
 Bj+dJM/NMrXVQlkmGNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070035



On 12/4/2026 11:35 PM, Mark Brown wrote:
>> The VA decimators can currently capture audio only from DMIC inputs.
>> Add support for routing audio from SoundWire microphone (SMIC) inputs
>> as well.
> 
>> +static int va_macro_put_dec_mux(struct snd_kcontrol *kcontrol,
>> +				struct snd_ctl_elem_value *ucontrol)
>> +{
>> +	struct snd_soc_dapm_widget *widget = snd_soc_dapm_kcontrol_to_widget(kcontrol);
>> +	struct snd_soc_component *component =
>> +		snd_soc_dapm_to_component(widget->dapm);
>> +	struct soc_enum *e = (struct soc_enum *)kcontrol->private_value;
>> +	unsigned int val;
>> +	u16 mic_sel_reg;
>> +
>> +	val = ucontrol->value.enumerated.item[0];
> 
> ...
> 
>> +	/*
>> +	 * This mux selects the input domain of the decimator, so ADC_DMIC_SEL
>> +	 * has to follow it. When both sub muxes have an input selected the
>> +	 * decimator stays powered across the switch, so va_macro_enable_dec()
>> +	 * does not run and would leave ADC_DMIC_SEL on the previous domain.
>> +	 */
>> +	snd_soc_component_update_bits(component, mic_sel_reg,
>> +				      CDC_VA_TX_PATH_ADC_DMIC_SEL_MASK,
>> +				      val ? CDC_VA_TX_PATH_ADC_DMIC_SEL_ADC :
>> +					    CDC_VA_TX_PATH_ADC_DMIC_SEL_DMIC);
> 
> The value ends up being constrained by this ternery but we should really
> validate the enum passed in from userspace.  Should we also have some
> sync with DAPM here - I think these get read during power up?


Agreed on both, will fix in v9.

will add the "if (val >= e->items) return -EINVAL;" check that
tx_macro_put_dec_enum() does, and yes, these are read during power up 
va_macro_enable_dec() resolves ADC_DMIC_SEL at PRE_PMU from 
is_amic_enabled().

So in v9 the put callback calls snd_soc_dapm_put_enum_double() first and 
only programs ADC_DMIC_SELonce it succeeds, using the same 
is_amic_enabled() read instead of the raw ucontrol value.

Thanks,
Rafi

> 

