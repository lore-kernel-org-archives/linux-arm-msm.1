Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347638;
	b=ntrqLSwfjN2sPn1WW+yFna5Ac34kO7aYLOCEhDwihvkcmu7r+OvGxGcMO2iqtJ0KwN+e
	 zTlnExc8/Dm80+PG0+sbY+fmKk0k9+SFZWrdoczbp01GpXNN5TENtXW5KyzZfOXcc/xI4
	 rN7BiuUH7GgzADJdPSSRt6zlk7adQnLztbnJUIn4ovzYKq/x21H/5cf4CsBpx0IcUdGj/
	 xY2/y1JzgIUXXgixCtUhsW+W3a7pCE+R6veKWzLb1tp1+NbdMgPTKpOCoTCh3G/sKunpQ
	 vgGTstzUmS1MJEJ2nhozsufR9eFU6MkUXaunejJWUNbS0vbHHfHpLt21YGAXLk8oRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
	b=XR1GBbFa0T2ypCpoojbmLEzcAtGMsR7ACHxZ1JLi3gjiEqtSewulZiGN+uHo3/m5MI7m
	 +usypKKXdl45wtn4ktrKo2os5yobSgQgEneCrLIEMmdmZoK1gT2o7xW2XiHCJLr58vy3a
	 6q3mbgDnF7rN9Zpfr1scEUjTD2auFP50cA5R75rCHyvjUe0GWcGNZu9jfdxW3Tv+oUQpx
	 XRyZe0ocyHst5cnUxIdwo+K+iqIGgy++/06q3EsXgCXRNWcjwnVCPTS4ePK//Gyc2mSYN
	 zO8ku5CcyEtwvM5FpWZmohRGkDxQYi4HqpB7fKBVq2/ZtaExKW7djYvQtwqm/Im3PAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGj2OqU6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A1A7606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:13:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A1A7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuKEFYzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WGj2OqU6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WG4351429
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:13:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=vNaRCxcOu+KxVjM+/kkIXHhA
	ny296aNkmznG/yB0bME=; b=KuKEFYzs6wxo8OsPG3OjkinTdVdzoR5KfiqlnAUd
	cswUYxlMrm6G9dh1H7hySonAO9jQ2ItcjZNB25LjuNT0ZD2AMCb01MzZsQs1uztU
	NqUkXZiNZFjUMqniP9xzm3xzOl0GYm1D83dIrIBbrZRuakCK7FPdLytQH/dM9PfV
	nrYZQGlHhlxObBjBT9NKoEesdJi3wQZlTqmQf9tYy4cj9YG1J31aSmvB9vyUz+a3
	H6pufGsFkQCdRLOwuiNgNoOKPW76zXfRVM+Y4SRg23h4r81FcXdYNvGkXxwzuFO0
	hIyhDbT8O5cuk/3RwsR2GkEKj+OnMMTXJdXNKi+EMAsWaA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gv240-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:13:56 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so660461a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347636; x=1797952436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=WGj2OqU6yG94ohBHO6KDfIHUiPKcGNDVV4oZSB0MsxU+C0gIYYB1bYgBkfdf5S+Onc
         xtfnXL8zY4q/OP1aGYMKRogtoNmzunBF9ecbzfVyale+gU2CjwlkI+D++v2OZxakTr2B
         iMUjZCg3E+svCoib1e/qDdLXguUdIskPcIPoXu+svMNA6MDYhHMEvs4gfeg3d2j4XrVs
         k46azjc09GZrNKk829QPWNGwv0u8mAARrNAdCQ+qdtoQuAs6/EHUMyEHQiQgWbPwRKCP
         jSA4rMlD21llLj7K7MOJktdbVFlfR6vfJBlvyYlo9CCiG9VP1Arx9Bmsr1TuzdP8t0R9
         Z19w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347636; x=1797952436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vNaRCxcOu+KxVjM+/kkIXHhAny296aNkmznG/yB0bME=;
        b=MstyIs6MqW7cbbl1Y9HMsUdNeHOF9LclfH/MkNhZK/U6BcPcyLPWlfQQNuYNsdMT2B
         ws+MPgMUjcHBSOaRGn855snrqwK90XMJN1jGzyfzjvX6ghGWq/+5XIrTlYKN8DaNCZTt
         iB5D6OpubBO+QlWTh87f80I9dfFdJLBvSCUj41uvM29Ah/JxWot0hPyXfkbkoDxMrbPW
         EoML1MNO0vGRGFZap4qAqdV1J1A5rpFpVwxw0rpWhBafOZ+/lFrlcKpC/ww0uV3t/qdI
         BBCkCQ6w+nm+cmm50DN8r1QBULAWUBk//IVipNT85PUyyDLL1CFaK3OGYPsX1/XrKe1s
         Chfw==
X-Forwarded-Encrypted: i=1; AL+hErFuNuHVDIaedMizvdPSkktGq27b+jeJab++hAakHDuC0tpaty3jo0dN5rx1D94KrUk0o3sFQhLttopZZOQk@vger.kernel.org
X-Gm-Message-State: AB4q+uFBPqqAAfjzoogR5n6sQwtW4RIp1c2d72H9gJU9TudniTZ3jJI/
	Pn2bySOVM7T7i7B/t2/hyhTOoxIKa/MFyVGv88lffOdQjXoX8fMcgFOVsTw18+wMhxZn5q0sGg7
	SiiUGuQ1+frkVnK0F0HAoUqloTk9Z9LnPMXVkQU1iMlx2VJS6C9aPcqZswQKDX6Ew4sn+
X-Gm-Gg: AZFdTZdJ4/nDeuGEOSmLtb88McEU/H5l1lO6KFoxVMHTVbpwTValiSqKU5zXbxQFMjp
	0jBNicNmpcyMrn/IUCr/rlZT5GVFGkc7My72VZUF/N1vA0fHGMGcmVWRNDNBuPbPX0WuEu3ZTk5
	bWw0wU6DfJY/aWSkh6YrAdMGL2C/1rkhZkPRUqZYiWC9yPiYJoCHizyW1i8bhQdM10AFV3BLBMG
	kietoxpAE+ZFo9CmLu0yo7zUhP+67V2Nc82RehSzEbgdd5gYDpetkRBQQwGZ6ciSQriXO6qrSij
	vVECa6j3DaQGYRdrAIly+ZEyz3uClTpe6aKIPjz43tbyuOAwTfh4Q72tvd3njlkrl9nRdr6Xm0p
	6nYciiQ7oeBD2+pUKo4SFKNEo80px05Fm3B8J9GhMUDOM3vX/ZyWTOJm/pu2lfur/mU04xiHy62
	p9Vt2n9kXugz88
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720188a91.33.1797347636006;
        Tue, 15 Dec 2026 07:13:56 -0800 (PST)
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7720144a91.33.1797347635460;
        Tue, 15 Dec 2026 07:13:55 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm4693605a91.10.2026.12.15.07.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:13:54 -0800 (PST)
Date: Tue, 15 Dec 2026 20:43:47 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>
Subject: Re: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
Message-ID: <kmigyh2bv2ilazg4qgtiaef7fbxrtgzlvjar55nj5m22savg23@hnoqjfhccskr>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
 <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
 <20261207-galago-of-strongest-luck-bbfc95@quoll>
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
In-Reply-To: <20261207-galago-of-strongest-luck-bbfc95@quoll>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1zcoXqK32mFN
 ylv2YT7XY9kV0z3nVcaxh5Zz5154BvWjX6aeIMcYIToome9BbSwDJO7NeR05YGcqVwbnsnY2KCS
 /aO+gGbAGOVllj1an9xZmOqWC7V5vQ4=
X-Proofpoint-ORIG-GUID: 25P9V_Zgxm1c0-fY5icjD8ALS9UZmwTY
X-Proofpoint-GUID: 25P9V_Zgxm1c0-fY5icjD8ALS9UZmwTY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXzgk9c5hVEzUg
 k9UhO4P/I8Q2oskcf5/zzY1uHMFfOeHli/7aUVOFEGwBUI0nEINAkdwPiEVD5UzzJnSyV2a8NoW
 RdlUzHYqwKTVnpka1Sla8HD9TZwF6NpkZi+tKEdPNynNRklQXFar02PvFhDg74zpASZkyO5jI/F
 i/lwANEs8tkIYQY5/ETCw1SCOACLVdgz/YXLCfmXErsCs0InPLJZzeqcaQOw6YBhQc1bpOVDWkh
 rfN9rec4HiA4FGebNMc938wqNtnBTnI3ebnCHuHFjQY/NRYOBjtMxgZTyLZ8pEHlTGYF/x3Hv68
 rIB0BEfiNk+9YGAvq8iqG/JDm8niIu2ve4zFGbxL3xdArO12MVP2obNycQKKjsM+feYHtP9zKoC
 8J2YuaFx25+yhkS2o77p/Uj0lc5+66+cSBvNUlxOoId4/Et3AXQ39gV0jdGiVeBnssEQBXsOKN5
 vlyFM6+NZA5Dwi+Sd6A==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b215934 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=r7wLNM66CcO55qlQdfQA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Mon, Dec 07, 2026 at 05:04:41AM +0100, Krzysztof Kozlowski wrote:
> On Fri, Dec 04, 2026 at 11:20:04AM +0530, Jishnu Prakash wrote:
> > diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > index 2701aa755f31..64d4e26d16fa 100644
> > --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> > @@ -82,11 +82,42 @@ properties:
> >      type: object
> >      additionalProperties: false
> >      patternProperties:
> > -      "^ldo[1-7]$":
> > +      "^ldo[1-2]$":
> >          type: object
> >          $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes:
> > +            items:
> > +              enum: [ 0, 1 ]
> > +          regulator-initial-mode:
> > +            enum: [ 0, 1 ]
> 
> Here you explain the meaning of values and provide path to the bindings
> header file.

Ack. fixed in the latest series: https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> 
> > +        unevaluatedProperties: false
> > +
> > +      "^ldo[3-7]$":
> > +        type: object
> > +        $ref: /schemas/regulator/regulator.yaml#
> > +
> > +        properties:
> > +          regulator-allowed-modes: false
> > +          regulator-initial-mode: false
> >          unevaluatedProperties: false
> >  
> > +allOf:
> 
> Please place it after "required:" block.
> 

Ack. fixed in the latest series:
https://lore.kernel.org/all/20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com/

> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,pm8008
> > +    then:
> > +      properties:
> > +        regulators:
> > +          patternProperties:
> > +            "^ldo[1-2]$":
> > +              properties:
> > +                regulator-allowed-modes: false
> > +                regulator-initial-mode: false
> 
> Best regards,
> Krzysztof

Regards,
Kamal
> 
