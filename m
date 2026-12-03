Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306140;
	b=hIgLl8ch3kHzN6EJAG6v29WeSGwmgutJReFjOXPkK2x/775uTqxLR8uPpu+uCn8a51MF
	 rSWzCXS9gqVpQ7mNANYKPa+MCoKCv6P6x0cQAHJV0XaKiLYzuOQnrs3Fw4e9bKsD58sGW
	 Njkx9j72Mq9FPcvg5csp4g2sLS5/Y5NKOhDzlvCVpv6sLK1iZABNNnPcWprOC0NWTyA75
	 yRDxtBRo7Kc5Ervk9IAqXYSPqjQ+nad6JLhUmpJoQMWgE2pksgYNStyykL7ywVWjJqO8S
	 kcIJ43IFlg0iU0Bq/THK5syYbeja3hqvpsK8q9loUh1zx41sIByJO7fxiC/2hwQLZsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=;
	b=YzL0VcuD09Pd2TWL4TH9bRDEz9GRsNYrzmp+/UEq9aR9qab/EG5r4QQqsAgnLamF2SHO
	 e3clsCq7HbAqAnTDuyXElnmJLm/vNS76f+CVMT7H1/tc4mapHODBv4jD+xNtWiU980Mho
	 YJe8H1fqzEJ9PYzQsoHI5gW2SjqLd0cw+f+H4wismCvoIRcB9qwDF3S/SniuVXJ3NmGnh
	 VbD2So2GGkDs/kvun5IqWIUyfHpgOhunJaQJXyC1rtHZ5TvNJRALUh0sl/1tekBvrUJT2
	 dyWGK1olDKcstLc4qCLisHm+5zSxrhSKuJTDMbBj16IQnrTKxrR+2SvmbID7YD6u9Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZxW/IO/w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afDPOENs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A925606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A925606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZxW/IO/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=afDPOENs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Dm3l7257907
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:55:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=; b=ZxW/IO/whO2bOOHr
	a/4IaCot5FqS0kMnQX+etJFZedpaUGW4+hif5J01cTdBFZabf1WXo5F5Ar0bYqxX
	fO9Q8UdS6RlvP1m9xYUxMhYoJ6i8iw+tR71fuZ8BzLy0PsszBP7BvfsTiSDk8atU
	ockyQEiN9fid5GoBsncmhsu4n3A0BWxkWwhsSBqJecgaNhKmnIuwK+Y9Txik4jKD
	uF6qG+NhlyuZlkcNhiugX4Hb/7pO50WcoKrL8RJcW2EAzmUKMoWKHzeQFxeov/qL
	ZhBPF4YGHj63Rzd5rPBQvl1IOXf9iEE3ZZ/AYG+mHQ6ueGC99sSZ4X8FH2zKhu5A
	BGRMWw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395htv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:55:38 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so116530775ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306138; x=1796910938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=;
        b=afDPOENsAm7b+0hH54VgTZIuposC17IEGU4LSJ/VaPx39QaEOYlDA+ug7G9FLImFu2
         RB59UTfEctgbs//oVWy0E1CvhI1A3ykVoeMxYGkqW1zVZ+eOyGisYVegLBfJh+B6/lgq
         QYI8IFCU8aoGDwjYcOIvbQRoP2FrwUvj2qxy88XnnJ9//vbAxk7CFGyeaJOJjI3EuScK
         hULRGzDBusUo3KFN2l57ZSXaerzkNynTTKqFEbbqxQiAETCrEmHKlrlfZmo66XdhMn1G
         SLm4XdyuNIt7PC6/FIhNNNTHq00BpWNs7YqCiTkS39EJrBD4dr5vWYRexDS4yN45zO9v
         P/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306138; x=1796910938;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OZK1+rpVIh4FCwayPgLeT/3Qg6HbzT7/D+DinL48ics=;
        b=JYY23NhH9hP5tLQcyqx3gkZz+gUpwpOEG2dTUTiAZJUeN32Kv8DRic8h0vv1Z7rrv/
         o6I+sMKd7Z5D/cd6IqjsSYrgW+nfu53HZKhkxZPFh4OP0ojuIGX6yCfWTS5ESn0RZBk6
         THRjh8vNQHzW7l4Pfa650yh9tYiYDc/EXifcvfzl9MZ2WFo/qvb+f6x1AI0seYtLoMni
         mF+EbVGixZvMwrf4myWINWuRactLX2wDGPTAl6ziEeiFemkpLT3JKudB4Ix8t5lbRHOx
         UbtIBCwmV8TPNc1BVGpyY3QhgaQi3of5I5kXC3/5lf16S9jK3uEiQpQoKWsBh9ZZkK8i
         TNYQ==
X-Gm-Message-State: APuU4Z9CpZ7bCJDxglp4ZgsnglfDg0Yrc4/c94pkWS/aJ0JTpvVfpgxh
	2KVvNW0mmislK2P1KTXmfaU4CljacbxK4DAUv4yoxltmOlWOT12DAUJHKhNU3Y20ouJpM2TO4w6
	+eUcGJqklDLlGq1MzLWPQ3oHpJb9m3v8gjwJr5QoDujBtAGrHnpClAkjSbuec5PbtgkHp
X-Gm-Gg: AZFdTZcv7LcluOsCimdLHCTsfFDA3VZiF8GnJ6SRRQdAoiXcSicb79IHj1YyzfjyAlU
	jYeBiU+dMnVJ8HjHShHUD9q4W0ZG4rFK0IdxwSlgkY2XodurRY5pgeVQI2VDSFYVLeicN3iueZ2
	lSDI9Mu8I69Qq+ojDgaRJMHMVC2YnTsQ0lF/DfUaYcJj2021goaIM76RnUk8oNhIG6yG3t4c3Ms
	UkYceNF6ZGvF/KsoPgeQFDreNFpjk2lgiKZdSK8mk91Ny5W8NArfGaPvMNOM2guVSzLEHbbUm7/
	PEaxd7rkg+oli70qgWDSnnojtr+/6Fs4hsk0jXDYgRqsiicW33mNVyH3BbWebq90iAZYC+czBX4
	tQ0m4zuvJzW9Fag73QJqYlLvW7tTYXVLFMMn4uT8aBjTDP1yW9VSHbsKZBUqLsRS7sId8XF/4hx
	EWweZPJPd+SKNeoQ==
X-Received: by 2002:a17:903:94b:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f03f1bf19amr471439955ad.35.1796306137987;
        Thu, 03 Dec 2026 05:55:37 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f03f1bf19amr471439735ad.35.1796306137480;
        Thu, 03 Dec 2026 05:55:37 -0800 (PST)
Received: from [10.217.216.105] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm221867385ad.63.2026.12.03.05.55.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:55:36 -0800 (PST)
Message-ID: <d6a52b39-e03c-41c5-af1b-bc252a560b4e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 19:25:32 +0530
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
Subject: Re: [PATCH v2] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261130-mahua-qcb-ufs-changes-v2-1-35d6b0650d23@oss.qualcomm.com>
 <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
Content-Language: en-US
From: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>
In-Reply-To: <d90dbf38-421c-4b36-8fe7-bda138a1488a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b1174da cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=YuAd-qDX8fG322RgiHIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7PcgvWTgty4W
 RaTkmYGwxnHhP33bqP547z5istLAuoyFlRRSpcLqoNwiycbDucBbGaxFvINLvEATknBV1UY2RWN
 y7A+Djtn40K1ajHe6czcB5fRIiV6gGrj6HGJVid7Kvfir9VHNa1iu61lsWpSY+dNAsBl9RclIoh
 WzL38rM5fkIx4mUpM9wmtPU83uZJodsE6CSYvgg1+3xWQbPw0r5drFhdWmqUjnLzTz0z2bcMIIH
 enShqi5rmtkk48nRSdR8SgQOto8S+839QoFvbKA3WWZUK7KVb8Ayk38iVU1X8ii1SZjeDtpfR8x
 V6rYZV7+yDzQHKk2dXzwkcfNjnvTBdu1wdWaCj37ZD4FjEET9lO3oM86S4UTCBJLBupiGQHovCQ
 Y/ir4iSzpJura2e98cnl1vvMqD3BqIWfOyVwAls/82l3OT8mM3UXq2yPaZpqt5phkF0ugG1jVj8
 KgqTafUCxxN8um8wvuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX0qTDrHd2fU2z
 Har9Jb6IqLbUV9/gPx3e5Qlwn6wl0MxBmSiE+n+piE47SXTPBEu/S37wI0zodv9boSu4Weo8LEQ
 wEbIhgivY+jozv4t98Fk4Npqf+7ClMA=
X-Proofpoint-ORIG-GUID: uxYF-S3ns7YD-JpL2jXmFhGHVfF4yQwx
X-Proofpoint-GUID: uxYF-S3ns7YD-JpL2jXmFhGHVfF4yQwx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054



On 12/2/2026 8:03 PM, Konrad Dybcio wrote:
> On 11/30/26 3:11 PM, Pradeep P V K wrote:
>> Mahua reuses the Glymur UFS configuration without any changes.
>> Move the UFS controller and UFS PHY nodes from glymur-qcb.dts to
>> glymur-qcb.dtsi so they can be shared by both Glymur and Mahua QCB
>> platforms. Also update the UFS PHY handle for the symbol clocks in
>> the GCC node.
>>
>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> +&ufs_mem_hc {
>> +	reset-gpios = <&tlmm 250 GPIO_ACTIVE_LOW>;
>> +
>> +	vcc-supply = <&vreg_l17b0>;
>> +	vcc-max-microamp = <1200000>;
>> +	vccq-supply = <&vreg_l12b0>;
>> +	vccq-max-microamp = <1200000>;
>> +
>> +	status = "okay";
>> +};
>> +
>> +&ufs_mem_phy {
>> +	vdda-phy-supply = <&vreg_l1c1>;
>> +	vdda-pll-supply = <&vreg_l4f1>;
> 
> Please move the supply assignments to glymur-cob.dtsi (I think the
> microamp values belong there too)

Sure, I’ll move the PHY supply assignments to glymur-cob.dtsi.
Regarding the microamp values, are you referring to the host controller? If so, 
moving the microamp entries to glymur-cob.dtsi while retaining the corresponding
supply assignments in glymur-qcb.dtsi wouldn't make the configuration less readable?

> 
> Konrad

