Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333123;
	b=yA2rcifr+Z+gIe45tZTZ5OlnaQf+2ZUzGkAbSIkSQwvXv5w3r9yBnRuBGprQzyXogSnB
	 O9L+AnC4p3/3GYcBu9JEJyplel0Pun4wC9yjJfeProHY5TydNDo3dIzBJ9npNAXHnp7v0
	 cQs5WiXzHYuGIKG3p0UmaaGSKwQZ88y0d3qeFWX4w0ol3j5+A8jiCAf5weBWY2fgGsNUC
	 lwwz1G/Zvgm5xxTV86wKrqBDgFRJrIk//gyE589xSgSS6Vq0hSHIHj1NVA2eNrfnGGRlM
	 0TZtPDXH3L6Evo47JHH+x1LVqfT0Uq9P+Gr6izSjuJ8YXcSIVvFlOJYBTs5aYM2/mfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
	b=I6xiJWH923/S7SnmUhRIonhL4R1v1z2ufhxWw8sewJEca6UOH/ANZkDETufSHeljWMZ5
	 8/lXMSvkELjXSPROCCumCe5QiRGPSmW6mCW23tDEEm2MfcP8/yoMl7/PG1if21Ie69E09
	 mTmvn2/cZvjYCt7NFI3fMVgA71Ec6n/QbeSD54eg60X75i3d5WZS0iAlEYUgMX5kscbRC
	 x4pF5dt88F7t93jJsEDOXtQUMmCwhYWdmeQX8oQ1hGc9l/JiwaJQ4JkDzEiePoKc4vYTh
	 LcbRRItWqBKoKKllGZXdI8VUH8teRcQwC7PVNKCcjnDEEyEJPshhzuZJJocdTjdnqOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDFA606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDFA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pwyWdwvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=epq95FEL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6sGp144710
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=; b=pwyWdwvSLBxO+imX
	3LextkUd18Sm5NswVXkTPGP1+eg6XwVJUp76Yyi+XlxzYlco/5n6ltlaVrKiIlcV
	nlDDsWfZwVsSPyAdFGw4W/ofSslORJEr+mhAYmJVQtD9Rgk63bkLWLQoPYz427y3
	Mnx00AcIGV37cY4tO5W2Hu+ylM4KuMPKcr/shsd9+kg6+eYTetbVfw2TNB5ixJAJ
	UMuM98RjoehHEPpm1Q4hDFj1icPe9m2QCpKo2agAi27YfCrwhAYxbMGqIdY586rO
	mojrxU4fjInumluPDI1MddrH9xmKK2CVRqj7dnB1g5nfS9l1EFz84zD0cFiLUiO3
	7k/unA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhhrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:12:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso607291a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:12:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333121; x=1797937921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=epq95FEL/HXcql9ReMkIqMk4pOg4wOBjt7BeKany0feSftHegV/RXVodFHfpAv69Sk
         kzJZ7SBDD4tnbKC9nqHebmPmYCuhHSkJ0H8qmFw0P6C1tRHpGswEG23ZwUzV0vRmxgQ4
         2tf+0LBWgf5wTAN+UvWsojL06sGZRgWXQ6jGSU8Ye4jI1OIfEg2lGAfHp5+oDanNT9PC
         gG9CQwrSmbYcgoqPX+aaJu+6eCxn8uovSaf2uKsdJoBANMlzJidT2vGxxuy81uNyvIcz
         Nqu/g3dwxyYcvtBUDoDWojM44VznXMWq2UGxqjV9zdv4M7PclwX1PQSJJ+IhR3FpV9kC
         vvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333121; x=1797937921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfj2mKfdWQRsd+BTjpDGWZCLYsO2nfiaH3yxA58Xoxc=;
        b=mpZXcvInWpCT3gRxWScJ8n8MRSUdyd1GMVNpyvq3p3OJB9cWnYWC2G3Ur+k5rGjim0
         EpzQsb3HnB/oipOlk7ZCI1txO/wjO+WD7e/Zs9nfRfrSMga7gMfHxr8ztqvswL8nTpAN
         8WYYYdnGvDHYc7WfUWfcalABqwiEN6TL69ZyDJSPt608gSUfFxhmflj1k5z9ri5ZNAJE
         HjsWeY1/NrR9o/aOJqLcOVPPgn8EkDS2Pxf2LaWrFwPwGQXYCswNyQq5exH1vZi38RjW
         6cWqgJOwfJFM//w6wtO61E+eR6avR9GdlaRbWmdB4wvS6aoLVlX3QpX7wv5vJf2oGLJJ
         0G6A==
X-Gm-Message-State: AB4q+uG94KDldP9caArL7Xr4yMcQqgTcJ5Hj2C5Zq3kZT8s9YDoKNVuS
	9cgMc6y5iSxIn4kjXvqbPUasnKvTeBlNUwSoeGj5fZ6LljHd8vynQNnr8Vy44GWbv30eedA4fkQ
	bjEhroWhGG/Mml545sK+KJbQyQZYlXFwPBCjYJZVQPcTX2lpl0F/PK132VUkYkFYAx6e1
X-Gm-Gg: AZFdTZeAHyiwGghGYIIwoB7mNdU0knzxTjBQbk/m3INckNF9VqvP1dVLzgLc9cJ/LSn
	ITNLizUWmGBZdBpDwytRHy/9tXDJ9iDeFoIdlAphNCfgqqVUn1myUrv9QwyyIYmMYRDVnUxKAwB
	4balei3tWnOfT6bLFSHe4TTxSTNroAL8RoVnyihtxPR+UyBZZtVuc0x0b7llBCo0btoyI2PuT03
	7Tf4d4PNnPgpIY+zNtWPgC3JFRP7NKWiY1h2G83orxMwHJqRTe9OGRxIvKVZR7v+HyEzYz5K7FR
	wbN1rKcS3ADx8W0Yp3XXcxCAMqLdKjNxxo5GaV7wkY3q0Qf4ZC3YO8vPWSwHAO1btVkDj7bDu4U
	MPr4wiuRQ4hovIsNxbpN8n4kXJyunlaZgmouh5L2hG2PN4hJ1+zlTZaxGXwdfVz5oarsiKt1oQw
	==
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851185a91.46.1797333120649;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
X-Received: by 2002:a17:90b:5810:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9313d49b4mr1851161a91.46.1797333120169;
        Tue, 15 Dec 2026 03:12:00 -0800 (PST)
Received: from [10.219.2.244] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm3490719a91.8.2026.12.15.03.11.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:59 -0800 (PST)
Message-ID: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:41:53 +0530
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: T3BDZAENsgciDH5rcYP19jCD8SsYWjs3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX3DQg7mXGy0uv
 6cwayYIMN44cmQcQUniYQ4meawI9HEKwOOCJGaILemcsAqdUJbjoLykbZ3ptVnYrLqw1YwJFqeR
 QjOpFyB684hjwMfkxXYfAGEfeGb88CNVg5MtjXiaIFXRQkZtksM18RPrjSQL9NBDhrExBqhFiZs
 8unurIqfHmtJ5jXPrDo28aZGOfVirDfyreAQ20wZYjpa6oRSWRpwZ0RNOGPaVgB7N2jUZIan4Eq
 i+apHU4AKUFK/G7eRiVveV0iky6SBvVgYzWtEHeiYgOHUPcqX6Pxrc9Aa6Xf+6qMhefE2pmNhrK
 NazlmSl90pQPMsCUEs8bU9ew686cVDVFLq1hQ2C2DNNpO/emEpud4wVD71V6G4GSOweHi7TY2x2
 cplumINuT1m/ZqNioBFKnCnpwigOCgNxlXyxPsq4JXXRmRjXz6XbG9ji6anE50yk5a6TMOAQhk+
 mYNGxKCP3kXG+E5lJsQ==
X-Proofpoint-ORIG-GUID: T3BDZAENsgciDH5rcYP19jCD8SsYWjs3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX16hbNbHZZxPu
 5x7RHU34GpjFl2aGVXz2pxzp+/p9LBoE77FSK9sCX+gi/jEbM4ykH0NKuLhfd7zYm6Bt4XxqjSm
 EvvlepBjEXRPoWPcqXB5eLY5AhSZfSA=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b212081 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=k-VbekUVBQB-toTUry4A:9 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150044



On 12/3/2026 5:57 PM, Konrad Dybcio wrote:

Hi Konrad,

> [...]
> 
>> +	sound {
>> +		compatible = "qcom,qcs8300-draco-sndcard";
>> +		model = "MONACO_DRACO_EVK";
>> +		pinctrl-names = "default";
>> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>> +			    <&mi2s2_sck>, <&mi2s2_ws>;
> property-n
> property-names
> 
> in this order, file-wide, please

sure will fix order as mentioned above, across the file

> 
> [...]
> 
>> +&soc {
>> +	lpass_va_macro: codec@33F0000 {
>> +		compatible = "qcom,sc7280-lpass-va-macro";
>> +		reg = <0 0x33F0000 0 0x1000>;
> I am not reviewing this further.

codec@33F0000 will be changed to codec@33f0000
[reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
lpass_tlmm node will also be fixed to referencially redefine rather then 
overwrite

Thanks
Karthik S
