Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422119;
	b=OwpBgn81ZV4Lwv0eFyvLdZVIs1Yjq3py8n9fyDozahJ86h2tfHj/rzINUu3r4mE7JdO/
	 RpvyfTikeLfgN7W3JS+wJAe/s0Om9M3wDlgArUoabC/ycBiKjYkN6xyMFrt/L1dG3LkG/
	 sFzw33FzR1GX1kWmPgtvZHmkOulpFtR9KYBmKcHMg8SswDvZMngmpxrv3ds+Cg9mQEXz1
	 NjN2oVnM61ihS2SmTGNnM45qI8bhgvUmuqABqAcivpdLXW689/egcPHK4BMjXuhsaMKnE
	 +OH9ewUJgvhDcqLlnJIBanhbxC47ybPhJ9fybxMLqa/lc+VMcO5g86tdV14FL92zOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
	b=cLZrVgCsCoL3oBBTtHhkzp6kxNm1g60M1OVhI/OBbVGKVQBI5sNEIleh075z86O4OXs9
	 9UdevWkJoPuKrNxwCNYmrT1wcYW6KwpDCXQdE1CNXQpVONdXxdiegsFW/I0ZXq+/fR0l2
	 i7GSM0I3/MzX3kLRJp+ZBdTL++BiC5ejWJnU6gbeepMJgn5+4JYlF5KpoZq4moKK9sWpR
	 Tu1IlmC0l6Hx9MFR5Uxnjml5YrUnOOMT/GNoidspMaCOWUCWkBTLLDgU2oI7tPszPc3Yn
	 cwXe2E13q9KisQawW9MlesFXUx5twkzqFWWqfSjbX5sMBSh7runOnpvOHj6OhzYvxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2765606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2765606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbYAI3507117
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=; b=h66qhqgWzuSY+WgV
	3K/ha9d/w6xgA2Ga/dfozYZWe3N2QSqRx+5bx00CQq5LIwOe9Kop/gEqwdmzciOa
	JY+Ff3MEDswVkgtm04nkbkRH5zTjh0jJG7+WayHRZFYUsR/+CR5Ql6QbCsxPNwlD
	i1c1t/RnnlhvbJw/c636kGT3BRxN8PPz8MYE5X6QIVEhEeJqJ5QOUvMB7A19po4g
	hOSLRI4lPZCeGWiKbQxexLiCpcZdjI6yscc+mlHNtRAmZYgczyPdvpqNGTu80DB7
	Y5xcKZvyL4c81zQdSZXHrtUI/h7oeU76p1zEZnZ9uFTWyg6s0QRJO92onWsLHG/H
	rUw5Wg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7tsva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:55:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7401e7a7so38181885a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422117; x=1798026917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=DQcAFYNGj/im9S5MJ8x+a+JetAYm7x0yMvonKN7PP1N2qLu1WNkUXb1FAB9bsaxzQt
         ZK68TVnhBvVOa0qDPLhfu7ERKSzQ7Us9YnCOqBK18OwkTJscmT3eDdV+XYTpH3jUnHGc
         m2GMmbno59daamwot6Gr0Q8lDWMERcIbKsVCTxfHpcBsdcozuUZjZqfE9kbLsA13/zFX
         9ZSTK0bMtBZwZWajaU0kBqmBAwBCijZk3QIzJvWvKSTWFXGmndG8S/rt3NwGz/8ca9eE
         zAvDkkdjCAue5+ClsaE1Jd1wMsC6/UZJGlY5t3aZpCqgXOjfDXLr6lA4yJ68wESxw++t
         GeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422117; x=1798026917;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=eaRxeSHmHJWdR6axZBMzIkq5lYxyI+Y706fnZr+Hb8Pu2nwH0neT3cSixq9e1BvVup
         RU+Am9kVviGKNWvUM1Kq4Ysei/H1iJ2vqh5btWPmQxCfNXG0N5ps3p36+e/P8iXpPlpl
         0WPA60eD0Jkl2KylLKk2aLCnV1zGxq8CVoEorDo3JVZ1mnNGARqWWMljQMBtWqmOUmJ9
         vhTyT7K4On9NJyDG1uQTdyfmxAiXF/JrY3prSddTsrGOimNyf4JJFC1CB3NUo7tbvHHs
         1SmPtjRQhheCiU0F2UX7ABsplbuCG1lxZTZHNTvJdga4pOUwBNYdpIRpAAapepXunqIU
         fyfQ==
X-Gm-Message-State: AB4q+uH3OFKSClBn9nL2IrYwDGRg+W2VtCifZEbhFujMBjCL+5/3wA0D
	csVF1c7a/gH/mgiU9L683yA3C7bfM6JUzLFiwg2qmOJJ8MF33z8ozrI9r8u3sjVagxIcfywdNkq
	TptaZOUyz3f9FiioVUUOB5rHH5NLAihykz1UDJcfZRyYSj6avHdLAIk275cz3rPJIuyB7qKiZOB
	we
X-Gm-Gg: AZFdTZfQhHfaR4aA+/JhFHnYN/dM3RQyimRc8zhrUPM47OI3XZ4OkPe7/XzVlbbfUD+
	Ljvi9F/w4X6LzGIxn/3ZXlijurlg3UBOEEFdZagg9FehHEe4BC0BOMBDDmyh/dWng6mj1fbTtSB
	9dI0nMURXbKgKqB70RDrDYW55qgWngSMhjBAItl183AbT1lKgaezRzFudRt4XPZV1IBopHwAhCK
	WhwWS7Acq3Ux4SbXOVZiCUQ1NAlfwl4pLUtOPum3YvaQj4CYm7OACp+U0Df5hquxJPKjxZgSSaf
	Wn3M9o4p9Rn908jyPuhSvicplHeNKtD+5Do0JXkj0NpXFlqJtcoT7iySwbdn+oF317Jbm5lnrBO
	0xUMETT2orA5qyqYauANhHNf+v1PEiWfig2tGJvkAwSg9Y74SrCEBSF/AAJTAy+9xdB9YusRGpp
	4CyQbB8A==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379942385a.2.1797422117207;
        Wed, 16 Dec 2026 03:55:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379939285a.2.1797422116627;
        Wed, 16 Dec 2026 03:55:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm1654724a12.31.2026.12.16.03.55.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:55:15 -0800 (PST)
Message-ID: <c9317bdf-c2e6-42ea-874c-aa7bb989fa46@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:55:12 +0100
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
To: Karthik S <karthik.s@oss.qualcomm.com>,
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
 <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXy9OuWWwILwKN
 M3rPe/1NI211KB4lgT2iVfS5bwm7xjD2SCNz0MFLvxZG9jdUwoG0SYU/z+3pIfK0Ze16mLTbNad
 p72K4DbRAXOevXOvt8ExTVr+JrNMfMkOc2ns9/OS/rtLvq7usOkd0dBdiLyYHR4r8kyv6Zv4yZB
 BRBLNo970my49FLsOEJRX7wwEWq7KejB1B8s4t83/YL0pE9fFZqIBRvsgu1azvWS9tci1Syv17N
 Cf2NJoAbEJr1cQL+33ZCoksFTjpz7G4qGF9QnKHScYSfHn7pZ00Q2+rhmGjVP1/pKDK9NnSLxf2
 X4UBNZmPEwZvwttIbzBlcU+WKoGeIkLaUo4yDIE4dYJMJPEkKCboWCx0Vp0UYj8Mq+0UfEx8OD7
 +s++PHaSJEjK9UD/1JYXt69O2hQrS7gvC2ZSG0/rK5CjLBzKUMj9nh6XcJ9z/2/fk1uh7ShpZC/
 Zvp8yhx0lPV0c7uagZg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b227c25 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=qgzyzCSUDnQUnFa6LEMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX2z0/mUWhGQGr
 vrEsXO5epPumZe3kkZndiVbD9C05DJFHjwEldpZ9oIIoxW959fn3yOgGgpZhx5zVUS6j3YVQNi6
 cnPCG7XT0v9XavvkUDaXQMs6SS7qKBA=
X-Proofpoint-ORIG-GUID: aNu_e8BcFnCfkKZOcWh9VQutzd1To_KO
X-Proofpoint-GUID: aNu_e8BcFnCfkKZOcWh9VQutzd1To_KO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/15/26 12:11 PM, Karthik S wrote:
> 
> 
> On 12/3/2026 5:57 PM, Konrad Dybcio wrote:
> 
> Hi Konrad,
> 
>> [...]
>>
>>> +    sound {
>>> +        compatible = "qcom,qcs8300-draco-sndcard";
>>> +        model = "MONACO_DRACO_EVK";
>>> +        pinctrl-names = "default";
>>> +        pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>>> +                <&mi2s2_sck>, <&mi2s2_ws>;
>> property-n
>> property-names
>>
>> in this order, file-wide, please
> 
> sure will fix order as mentioned above, across the file
> 
>>
>> [...]
>>
>>> +&soc {
>>> +    lpass_va_macro: codec@33F0000 {
>>> +        compatible = "qcom,sc7280-lpass-va-macro";
>>> +        reg = <0 0x33F0000 0 0x1000>;
>> I am not reviewing this further.
> 
> codec@33F0000 will be changed to codec@33f0000
> [reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
> lpass_tlmm node will also be fixed to referencially redefine rather then overwrite

No, you missed the point. a board DT must not define hardware that
belongs to the SoC - that belongs in monaco.dtsi. The board DT
should only enable (and perhaps add some specific wiring).

+ you must use a SoC-specific compatible. If the hardware is
perfectly identical between kodiak and monaco (which I doubt it
is), you still need to introduce a fallback compatible in
dt-bindings

Konrad
