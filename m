Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033802;
	b=h9C+ooE3Z+DJbcvBd6dD033QJfqXEOkqF6NA1iI8xgHjCTiADIlHVqi4i87zedLJnW0O
	 8K9c+C4GJU2CARMKZMBUlxMzahMvqsu6tXnDvfGoIxlGh1mOawrXHboucSJmG0zQJ0bPu
	 cQuJSi7T7MhaWMLtox69HF2Fgq+X8YOrxgrxjdP4WjUYDX7SSnR11xbm0LfFCq/oVqgYc
	 rQEkALS4Ej8lG43ZwUKT1TCqp1XQOAwfaLX/Z7e212+haMHZz7yDznstjNITbNFAJW+O3
	 RufZhzliQv5BJWXKbn3RJKF+iIdd5xT7QUc9JAU4Iew+HzfgHnle8Ic+9ascin6HWLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
	b=V9DsSglLfDesw9fLemY3E09r4Wn9mkC4TAHTpE+CDKtniBsNI+D0aGlMz2txmaI2uKZf
	 m2ALa3Ie3su1JPCJ0gnLUfR8XmrkIN3iN0cGHExWP9K+hcPhgvA38HsV7B6HTxYX/ELgA
	 sBdOMVulbPn8+I5dULSzbVEQoQ54r2cGfY/i6NRja0RCH2sAqJCuzwxzAgWxecE91077C
	 e2UE/uazuwsexiZhg323OdZR61vRB9DxD7T6U+LmzRLwvUNwGiRV82Gpkt/x4WwbtjSnw
	 t4+VhLhmZHLQ+l4k7V4IqpkRhy/xxcvlal7Qisn+v6bg4hF5+mlnFHP2dMZzdKMA32Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZyh9DyS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCV9Heda;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C880C606A32D
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C880C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZyh9DyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CCV9Heda
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V54w2284186
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=; b=pZyh9DyS5LWz/7zV
	cDCNa4SkbFxT09h+qmXsOJRSbQHdZBDcGEz8M5CsUqAwujri6vLoAu0aINZjycAJ
	3GZgbLD7vBpCQwlHBO1T5IdD0/j6gNf90OIsaObE5eOTjptlhX+VatKQdLRMTqpa
	InXLoTvj868E4kEGcwP0LmfwDuvgyCmeQZoyyU5XC8tFByExHmZSg4p2Ogy+xNdr
	8brZlkIsFkB+i+IXjjIP6fE9af06OrGGLAwJuTp5CjwGckbk8rFSJfZBjEvFwtdQ
	04noSwfllpCo36I9DXp6wKFX5xJSkolPSbP1BluMPi6HRofl/avbXh9GiY2v2nDD
	cLZB7g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrfd1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495f7e03b9so92453085a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033800; x=1796638600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
        b=CCV9HedaTawNsonKONorzzPvMBOl7xuy5aNLuzTcyubUF4G2S2gKj0Is3Iq5g7nrWf
         /jdEmasHV5Tqu3fgimM9naFWohUdnUUUj5s1JmEPkpnCKhjn/lW30GQ2j/x1jnubDz5N
         tGGJg0Vxp5IVHs7Gdop5PRoBYMOMiNhSnxTUk76G+LE+sqgyLPS0umyfj9TAW0jIjBMH
         0MMvTo9+p2UjB+ITFWQodld6TxV2jQEi2kyZbFu1CjNGL1sfkdozHSbmj10tkjKlYqWd
         fB9rm9q2U8Wo97DxyVioKXJIf0bEKi3Gy+W9kXiF1ynfAbzMmmAEbQ1ea4myUtMI/n4Z
         4GcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033800; x=1796638600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/P9EqO7A5c+qRmbhAhoEaOp9wfMryP6W/Y5LSaEEIl4=;
        b=ef1UKFfgHt8+HWS6NVEUmGYyRsyDT04NC22V4MJYO9rYIrQtcUghabUX4FItb5Xdy/
         FC68kTRBOUBvDp6d9d6UfUMd8ng/BCYFIHmpETcVwaSY6ur6CFmiPfOcqjMg/sdvuycD
         S8lpoYvKWdCC7YGhxrL7kZ/NeP18NIytRSBF9xto+DWbKGhHnL6XP62HLGlZIVeuQ3uV
         AFsoxod4vJrSJoY76+uPznyrPM3wc/l2zGwFHQ6ppVSryoue5t8WidE/f9mDWrm7TOWI
         fEIwlNxVr4C4r3uu1Tqb9eU8Whi/ukO/NuvaiyWqfn3pEtX0u+jX/ZLeOhrOUarHv2O2
         VNyQ==
X-Forwarded-Encrypted: i=1; AL+hErFW7LMgtdYN7rXTbmK/BXrYO1QxAw9ibU+s0gwOGYrFTnVPRL8YxXNTkMEYNqbiGdQqG8n21bwcEkhkFAEC@vger.kernel.org
X-Gm-Message-State: APuU4Z+gLh9+2zveGJU3mSS0jsRqvMuvu+Et/376r6oYUoI4hdKsA4L/
	DUjhAJUANjNqSy5EfVVgN1Yq0gBPDWuFJZOhmLiwPNb5onWZ8FMMywavB8RXiSpPaE4plghZkwe
	AIHcS/2jQNX9WbfjC9Dlw5zPMPHn/Uu1LlPigJsEfa+T3MwnH5TiPLcsGnUMPFve8Shrk
X-Gm-Gg: AZFdTZdB3Qf7n46IsOarniq7LgfHAozRWZWWEuyr3PI8MsTAwgcKdodOE3usenP+yk+
	lmIw/dt+8ypt4wyQ5NYqWj6KiZRLoj3St+qu+TbpOoj25147R20/fCd6KSsARmSSSc2PeBZENra
	vBBTbDM4/JZoJnC8RpD28XoZr2a9mPpVixCrEiGvxPYLFxPoWZ4nawsLWkXBxNYD8WD1jITIty2
	jiMeaZuLPx/9EXietBvPDa6+vC2MVcJDSp27+Lky6kOHXgu51c5Jj1DYodfIJsNauIQjK30Ju38
	6EUMA3in5sJO6oAnjxOttPjHN3l1GDOunP7VXUIQqjmf9nnod0CkFqQr3/99a9VTNCoJik2Ua+m
	DWHAH9btE7KL4g96wSlWhH5A1nim+0bmjx7JviDHnvJwfx25rfGGFGExYGfBk99c54zRCo7g=
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5963029285a.4.1796033800008;
        Mon, 30 Nov 2026 02:16:40 -0800 (PST)
X-Received: by 2002:a05:620a:a801:b0:949:a385:d30e with SMTP id af79cd13be357-949baa12795mr5963024485a.4.1796033799543;
        Mon, 30 Nov 2026 02:16:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1196679766b.9.2026.11.30.02.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:16:38 -0800 (PST)
Message-ID: <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:16:36 +0100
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
Subject: Re: [PATCH v2 2/4] phy: qcom: qmp-pcie: Add qref and refgen regulator
 vote for QCS8300 and SA8775p PHY
To: Qiang Yu <qiang.yu@oss.qualcomm.com>
Cc: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        peter.chen@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com>
 <20260916102023.2054761-3-ziyue.zhang@oss.qualcomm.com>
 <ded7f87c-74d5-423f-acd9-efa83a472c2b@oss.qualcomm.com>
 <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d4d09 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=80wu_w2HJp7FPJEKWcwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: XS2OtxLO7htUE_0nQNK02ot809nIyxmi
X-Proofpoint-ORIG-GUID: XS2OtxLO7htUE_0nQNK02ot809nIyxmi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX75h7uCowHNPs
 h7bghQlnQe0Uk5lFxGC6y7KIWQijXorUySzE+6cpzzfEWu0kGRuDKaCbrgkZKwMv6+qv/2jGhO+
 tsxXpqUWpjvo4B9Nqh0hiSnAY7MdR4E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX5RXPhleif3iX
 VLYI4V/Mo10CJXWeNFwVHMfkq6iJ4Wpbs7DEISWRPsWkGTOLpMl+EF5Jp92yJRQ3NPYPoS1oeXV
 WmGeoasd1zdtWmMzbbOL+h6XxjUIvAmQMxd5l5e6nVsC3Apuft7b8x7P5iPPKuIiNqvgeFPpTZl
 hzz3WMnYoTcvo3b2vd4a3dHf9XcUD0bAS5Wq4/laOKRJYKsJA+VLVQIsoCjORiqBpbq6LkGko+y
 6cCxqpPJ49N3oqm1cgyKy0I8d2+XYHGSMuvAXV+AE4rmQzwjIwxp7/HfFfcaX/sxcRc7zeNcBZK
 n7+ZuIQQie2RFRt8ZYHvUmr6mLqytiWhoa+JOd+abDMI0bVWrOt4JXpdQfxHLU/TksN7jNANNSW
 H/n0qKIJ9gJypRLmPt/ahG+quFtlDTPIA1VOB4Ooy5yN1acINYIBEM9k/a22Rl8JFu/FtDy5Lwz
 ZwYecLkJDAjeOse/M4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300040

On 11/17/26 8:03 AM, Qiang Yu wrote:
> On Wed, Oct 28, 2026 at 03:37:40PM +0100, Konrad Dybcio wrote:
>> On 9/16/26 12:20 PM, Ziyue Zhang wrote:
>>> Add a new sa8775p_qmp_phy_vreg_l that includes vdda-phy, vdda-pll,
>>> vdda-qref, vdda-refgen and refgen supplies, and use it for QCS8300
>>> and SA8775p PCIe PHY configurations. This avoids modifying
>>> sm8550_qmp_phy_vreg_l and breaking SM8550 and SM8650.
>>>
>>> These supplies were missing from the original driver, which was found
>>> to be the root cause of occasional system crashes observed on QCS8300
>>> and SA8775p platforms. Without voting for these supplies, the PCIe PHY
>>> lacks stable reference clock and voltage, so the PHY never becomes
>>> ready and initialization times out:
>>>
>>>   [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
>>>   [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110
>>>
>>> Note that due to a hardware issue, QREF actually depends on refgen3
>>> rather than refgen2 as documented; refgen3 is therefore voted manually
>>> via the refgen supply as a workaround.
>>>
>>> Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
>>> Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
>>> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
>>> ---
>>>  drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 16 ++++++++++------
>>>  1 file changed, 10 insertions(+), 6 deletions(-)
>>>
>>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> index da83358c97ea..ab81c6e584a8 100644
>>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
>>> @@ -4094,6 +4094,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
>>>  	"vdda-phy", "vdda-pll", "vdda-qref",
>>>  };
>>>  
>>> +static const char * const sa8775p_qmp_phy_vreg_l[] = {
>>> +	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen", "refgen",
>>> +};
>>
>> I think we could grab them unconditionally, as QREF/REFGEN appears
>> on most/all SoCs (perhaps with regulator_optional_get so that we
>> defer the correctness of this to dt-bindings for any specific
>> platform)
>>
> Do you want to add "vdda-refgen0p9", "vdda-refgen1p2", "refgen" in
> sm8550_qmp_phy_vreg_l?
> 
> What about this patch that adds "vdda-refgen0p9", "vdda-refgen1p2" for
> glymur, https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-2-ba508fc6ab40@oss.qualcomm.com/
> Do I need to remove glymur_qmp_phy_vreg_l and add "vdda-refgen0p9",
> "vdda-refgen1p2" in sm8550_qmp_phy_vreg_l?

I think we can ultimately just have a single list. How that is
resolved depends on which patch gets pulled in first.

Konrad
