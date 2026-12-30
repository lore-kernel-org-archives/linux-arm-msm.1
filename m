Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624008;
	b=eHGw2jHAw0Zz4aM2mW2SrPd6L/rx+1C5lRYIdcS4JIu8heseyDVl7QYDK0/3pmUPxxFQ
	 DfvDmFANQ9AaPNybWOYNtl/ml7aHyEX06JdzOIHmYUM5TP7m7fHvGJxFQYCA2dR6ltCvi
	 Exqz5wOay3n5RxtT8qQH3Kee02eDgRJjFT6jzho230D+vtfQCIk/hIlaZs9xeOzg2D4w1
	 c0rK80gGo7uilMk5TY1UAHT0RlHN93LSf4zJMtKmV072C5SuRf8RmCRz6ZaKjqWWqPZS9
	 pajbH69wDMwk4b1OiEhbx64fCOBryZXUlYYiZ07PUyAoWlCK0mCzlU8+yvJAXRhkauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
	b=sWfpkllDLy5/vuFu92GXLD6E1TZAiv22pvJkFINw1NjL0D6xG9NQtBXA6B9PnXNFe4RL
	 M/6xC4Dm6zTy6yeBE8aHJvSBNGrhvaYzs+SaPrbPasM77lgawIuU4mDREzbev2/SAA1hR
	 IcHOYYuObzeKB5x0z3praU4Z3gP+Mv4LXpfLHp3rV1KETLLCT8fYb1ynu4HA9cqVvVt4+
	 KVY97sWtgTpF9vCVcGmZr49erMg8WT/CpumUQi6/hZDnItCcbWbDhxKcjcONgB5yTGTl4
	 5Li4V+lxJky5YZKwQGo7KiMvbLXSIftJlZY5F1tTuyOFPtDdguRCLnFobA3xq5bSGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdTaEqVy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSpcsLAv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BA6606A690
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BA6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdTaEqVy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSpcsLAv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a8OE1201300
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kmaPvtm7YJ7twi37dQJCTyXU
	5UA3S2kXsWffcr6EHCQ=; b=LdTaEqVy7QKcY79uKIDtQxBMyXgpGX0rP/UwFGz9
	cKAZF+2U4WVlmurX+x+haQOaPlCEjleFYKjnnNDU07xpZH52LrwwuEQLgp1DCykM
	/22Kv7vMT83cfhrPLLgsjAgo0uwzZio1ph3LFAv1MMUbL4QNdRGA51jMUPBqktXZ
	lWTBPQmsHhVdTah7RyWuwyaF6GjdkarpBKLSWY47MuPw2UgZjomLwDpJRuFUG6A9
	F4bYsIElfrI4JMx3gZjDkrgDXWOn/PnlNAbodp+bqREDAJLCeNK8MM/YyDtCUWGS
	KLOFL2AfuiMBYRH6nFK5y6UvPcOQ1cyeHHA68sWWyOD87A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8a953-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:46:46 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e410e4b8adso5608190b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798624006; x=1799228806; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
        b=MSpcsLAvJ/SX0x1eYbEhvCLXAksB5/o0gLjfdNnk2gKRm7DCSs6phguu5lkiOz1Fyn
         EOnbohPqCp+al6w7CXzUqBfGYg+QyfZMYEPVMztFugj+a4FtbyAhptgR+j8NsHHds35r
         GG5q4cFvL8Uf994g3kW8bAFX4YeRphjaG/qCxkJMghJDovJB9mHno15c0APP2LwhWZzn
         ILgYdHxJ/bRm1aIXaPtFrDQDSS25RXfNZ670sVahYjYWVWkGTONprQwNWinkczJQB6j8
         3uo/Tpsf6PZYHmHLiVKnj+O2NkOiSEFDtlSfHPY5bc20Z3xG5WLDfqPUfy/qXyjWfI/1
         kgiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624006; x=1799228806;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmaPvtm7YJ7twi37dQJCTyXU5UA3S2kXsWffcr6EHCQ=;
        b=rq6ma2D7gUMmA3L9SeNFiTaZUIhM7pHm9BzkG4WIWrEof64oWEIUzjudJeX3EFSP9I
         /pNrHl7yHlrN2GKhbHcNzWubFbuH87l5FNOEZYUOxiVEyAIVigoDu6h8oclEgR5OZ82E
         cJcX8vEalJ9axZLr4q2XU42uSd4FVwy4oeLjMum56j1svqpiQ/77ebl1TQflbSukCgj8
         wwvgi7vu1pju4kmtza+ZwyYynU+tEbDKcGC0AYBHWfej7opyjd+1HecAWUkPJIResaW6
         +voh+VfAwXcn77ypMfg4/CWHurnnlcNtq2jYI63x7WPyFZvqryfAkHm6xByEe6qDXEWi
         S8Hg==
X-Forwarded-Encrypted: i=1; AL+hErE6RuRlFzhStQ+V/STAh12YsaiG16PhZI8fmsIdD9WyJwg8AYpS2FymX60i++JQnNTsnZX5RiQTMokXPDKs@vger.kernel.org
X-Gm-Message-State: AB4q+uHBFZIBYeU1R/nZOwzmZmP3SbQHA6BWlvHHHtQnZMJP9plhvhhI
	AcVirUzPLn4BHi6p6OgXmjwpObyvRRjFOQPQHi1p9bq2UraAG5/C294k5kPCSwHN4zUARA6Uqo3
	GA+jWxfcCcEByi+aWo6CKXwVGaDZ4a5OfwripSfWHkksmrL9U+8dNgbVE6UnQdX8knGEmJSSeZw
	cU
X-Gm-Gg: AZFdTZeAOHsXCV45sZs8SBS6jP5ZuI8cICFvUEkDJ2MbDqSwu7M437/pQEy2hMu3XQX
	0mfVLqAHgJdBee9l4KrYJOEv4cJrmCGrAKRyxwsb3jzR+ue0n3UMPklpzUy3vRgVxArxTYkWEyL
	BHMWHrNo+wuJJVcRA6idVxmlOWEnoJGHkeK3Cf22PMUMtxWfUBp82/ia4pJhi/p1m/nyvPr60p6
	hnw9rmWvn8qoOmg2parJbYizTl088npRnmwZw8GlALvUqpRum3eEbbs8cLgf9/4LDQ6djCY2O04
	vXa6pu5oW226RN4tZ80s9Lg4kK6RdFm71lsEon4e/3tVxgBx/BWDXOndLipuSd0yGfXwg/zVpVS
	L5SvcNoxFZfnqdFTwn+P0GITMBNcK2wdXEgncazHXj9gQ+2VU1A4pPHJ4xsO4QNdZFAKkT4Zol9
	08s7Hlba8q
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr20725207b3a.34.1798624006278;
        Wed, 30 Dec 2026 01:46:46 -0800 (PST)
X-Received: by 2002:a05:6a00:428d:b0:8e2:c9c5:32ab with SMTP id d2e1a72fcca58-8f274e06628mr20725184b3a.34.1798624005776;
        Wed, 30 Dec 2026 01:46:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm24209834b3a.30.2026.12.30.01.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:46:45 -0800 (PST)
Date: Wed, 30 Dec 2026 15:16:39 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: Add PMIC thermal support for Agatti
 QRB2210-RB1 platform
Message-ID: <azTS//a9THjFBUEO@hu-raryan-hyd.qualcomm.com>
References: <20261029-pm4125-adc-thermal-v2-1-8f405d9dac96@oss.qualcomm.com>
 <8ddb1fcb-5d16-4a58-8279-a8f574021626@oss.qualcomm.com>
 <au2aS7m7DrpA6B9R@hu-raryan-hyd.qualcomm.com>
 <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f1d45e77-cdd0-4136-b77c-b7e7e8fc31a6@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX6+MlR0emypCM
 lmDLjzbek1NHAmi+ImxoKoRwHGQWLO279N87WfUMctAH7DKMYQgTt+9b/2Qs4M6sMyCbcbr2/bW
 PDdnnL5s38MhPjEbIV9OZyUntvD6SON/TSfOLqdypwIm6DSRsZV/hUN4PH9nUe8QCtmg5+2ETzH
 +5DkRZcm4LwOi7FvdI0JDxtsKoMzoHr9dasVq5r4BWPsGmwozycKTi34oaIIkyDXc6Brn3d4n9n
 eLe9U9+16bJX6Jr3aH+cjyiYoQprkkxFggpSk1Vzxc+xPAW5tOdpBB6WkcBABiJvrOZWNMAqqZP
 eleQSymOeQJ2wgNecSfXg/immoeqDHTo7ibEpDFihBMiQlvxgYTfTCEyHsWR97KaDlaAKSq6LnZ
 i90k7eW296Y27tC/IHw1wsGLmaE3QDKDYj8hVbkdB061X2iItCT9iQ5qHdzVjU1tyy4m4kkRijv
 Q9GGJLO7lm3xK5qY2eg==
X-Proofpoint-ORIG-GUID: PIx07Y81MQds9w-qJjeL0TaydX71ZqZk
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b34d307 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=8xc0dK1XP5pXNCGLba4A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: PIx07Y81MQds9w-qJjeL0TaydX71ZqZk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNiBTYWx0ZWRfX7Uo2nc8gRCHB
 oYqgM6KSA8MRJVo25fkHaJYHZAbM7o0QuxHV7jNWAubMGBCj82ckkMAlQ/fQoHtVaTnTOIt73tm
 PnX/g8OrM6YxP/d9ltLOuU4C9jT9wk8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300036

On Fri, Dec 18, 2026 at 02:11:10PM +0100, Konrad Dybcio wrote:
> On 11/6/26 10:13 AM, Raj Aryan wrote:
> > On Mon, Nov 02, 2026 at 02:06:27PM +0100, Konrad Dybcio wrote:
> >> On 10/29/26 2:47 PM, Raj Aryan wrote:
> >>> Add ADC channels for msm, quiet and xo thermistors along with
> >>> their ADC thermal bridge nodes and thermal zones for PMIC
> >>> thermal mitigation.
> >>>
> >>> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> >>> ---
> >>> Changes in v2:
> >>> - Moved XO channel into pmic DTSI file. 
> >>
> >> You only moved the channel, not the associated nodes, please
> >> complete that.
> >>
> >> Konrad
> > 
> > This change is specific to agatti QRB2210-RBI board, if we move the
> > associated nodes in pmic DTSI file, then it might get included by 
> > other board files which might not be exposing them.
> 
> But that's the point, the XO channel will always be there, no?
> 
> Konrad

You're right that the XO_THERM channel is always present on PM4125
hardware. However, on other targets using PM4125, the XO thermal zone
may be served through adc_tm directly , in that case, the
generic-adc-thermal bridge would not be needed, so we should not add
this in DT unconditionally I think.

Thanks & Regards
Raj Aryan
