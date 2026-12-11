Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001716;
	b=oBLyaf4s3Ssdg3EPJM6gocwNGRtNGitPMf5G/z79B65xzgZJuHgguOOtMDaNJKmu7c5L
	 cms7hb2zN8Q93uxaiHdc64Gm6p3UM1isbsP8vYTrVzSxnNp7M8FlfviM7YwkSQ0C4Ik7b
	 yxQNBPFbvTf62whNtOPINlLvSgrzvkVqQeQGFdQ/T6ujD3jxaS8XD/KOUIHPnfAWb9D1T
	 Trs2ZzpkcHi2d6Fks7COLyKymHxBkJ7ajavRdLY1wbPP3pDt8c3VLTBuUXdoIz/Haqbx8
	 hIVu060Or6PwoVQw5HGC2Wx27wpb9QfUSgAa+OSsbseOagXkzUZXavXHOYnQZ4U00IQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
	b=j/b1sS8J2EuEV/MxMFnmJU6gXv8DiJ1EEyreQRBP9eluYq2CYL8pepIw+gbf1J8HB1tw
	 D/pzrWhy2rB1Z4woBcwVpMpiD5//d9MQ9+LIqdDF6tdmgm+EMdT0YHOMtAwrn6Q/Ixleh
	 aw9B+H/vidt93ytDCgtXYbkb2nGyHQGx4MBBc9vlkBQgGebdTXadYYO+g3lz18NHnHoEk
	 t+KeiUHuxAUua0v+eDkUeBglD3q+0Ulqvy+1g6YwndqP0J847OJnnE1ruqPsJgfxzTfp+
	 QVVAxPqAFQOZHkFVUQEczyHOpC9pViVRUe3VLPBaGVTLYMbYUb3DniyctwFbub9fM0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A2E606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A2E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mZujek9o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E7xnnBby
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvnf1897828
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:08:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=; b=mZujek9o+s5dyZuP
	7VeOpbNod64W6TdqLLd9hOZbe2l9TQpVeJzJRQfReAQ3i3T7BBuK7hZsfZoc/f+r
	NsnkG4SiO33+cvgbnMpy3mapRIGVOXlfUGUZwJEW8GNleiVSQLb7ZMGLAm0bBFzZ
	dR7EMVjeMbuHOKRXdEbPjsJaLZo8zn3Btuv51cU2mWvm6kN2gdJyO5psUvmRf/eS
	cp+Z0XT82T6gV7ocjJ9jsa+gFFsHgGdlwGfgudmcJi+UBQJuVRho2PhOdMnqBxUa
	wGyMI8/kOKWE5SOUoB06Ke7QONURMzmDUxy2i1Jvup0f7cdlH2XyAizhAg1tB3EF
	d0lccA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91tf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:08:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so124146985a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:08:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001714; cv=none;
        d=google.com; s=arc-20260327;
        b=pUOUKNrU2wy5vP7Tjgn+pOwkJea6YX2MzsLnxrjIXckaEZOKYUu0FY4GgiHlbr7bXg
         thKTPRpb0ldtVym/+yVto3dF2oWh4lZHAtwMPK9XkJPAL/mvy1NJ5hx2Sbi7NNCUuKh1
         OrZnqRL4Lsd/UDvfhvQcBcdzFgFoUuxfTgSHPK9NfmEBFxyPB4urzPIyVRwHuOGOhfx6
         akUsuo+rtBovlGPL+kIQEawTra/7gII4qfjUBBGTxLpYSRQj3UEX3nAdNUCJBLg+pDF6
         SkHXXzxQixwatKKBXT6uUVzQcUitubbSMjCMZOvRvImLs4rdY+WnirPbdn8W2WNpsVy5
         QcJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        fh=mGF3Dg+GxXqkt6xt7tm1+zhtHdHkng54mmqunVVSPkk=;
        b=qwEaMJeWzSy9+n/gX3DLxpxcfRjab3zgb64fboJLUz1T6W0anhxi5LvqNL0aUAeB4s
         ee1JBLRh5RDF/tDM+YZVzz0vRrBWeM74Qs1BTA0ahv2J6j3V+nN6DdvUpOdIlSB7XRrF
         objFPNIWDRtHqwd38GGDQ+oicYOvV+bS6Dfv3ZsguxytXly/xiRZnlceVkRTs3Xp/BfQ
         nSUo8GDyNbU/bkwadjVZY4NwCNxpiRozuk+RMFjM41Ez4ObPEgm+DhRy48R218uYkEwA
         1IJml7rTO4amB6UuB9zbqqd0+VITGI2TonY8q05XVDxjzkPlnwmK0wYNGf6yoyN8HQT/
         0ZsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001714; x=1797606514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=E7xnnBbyKC4UXBLUFH0kLkmIsGBnHVEFuQjAWHMtLlpV6YYbiScxebz9K1LM40+Wiz
         dEXMHDDzhTMOyQ4DYunIsCxW78XvFzC0eE/ccDplAOFhvhgM/x1jJ2Zh+7PfQLr9s4c+
         l5+Hpv8u2Hfzaytq2kVu96n5wsotBxjsPC6HZsfp2ZlG6/ZISyqq0RJX74wGEo4LRGOa
         i0Wub2CGcdUbSxdn3byjxBhxZLH16uRNwAqjmIfkkf408bzwfIM5lOt83u1Jsra/PxZu
         v4X8ZA0/1fGSzPhedwkkX3DFDwgGIgKcrHxMmb7EXHa2lxwaFaYI1QqXNTpE3HIWEQmO
         wD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001714; x=1797606514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1gnkHB9z40I/mMLSv2APDo3a6OkYWMqu8HtBs7f0AE=;
        b=e+uNo2Q1U4Pt4eEUBHVynbl1bWaAJt57N3Ki2KOLYZDMspwAuIhajoW9Wk2v9bDTAp
         fIeZNdQwXC0CtgpGU4E0hwXCj6Gn1J/TQCadGjM/d2xvX6gVfDYKF1a1CM6duagbBVNv
         aVcuMEgn/ZRkqgFs0LXOhF6pnnUO3tyjSnvBijJpxLgo+UNx2uZVWWyc+ef+pR4mnLPD
         R+qLEf0l5M3PjVPhbnYVu4pc1ubIP/NV4uHQWX9+mruF2GZEmbFkt/I0UUvFAlNZ25fk
         6civgeIUsEKlt4Kxoxgjh1aQBgPrwPPs4QbPw4KICqI0zTtXpCcFAUAMjGnHSfGTI0C/
         v0CA==
X-Forwarded-Encrypted: i=1; AL+hErF0KAbOpISxhSzzdcP//tqh4UOvySwnz1y8KkIMWoKQxl5hpPZ0UHOq7aQHaYTILvGjMfl5/oJl9z0J01MA@vger.kernel.org
X-Gm-Message-State: APuU4Z9JRzkUyGgs4D/HZTfPgvgncw5Q1cCbAiZhSfA4d7xpoxdIl2xC
	yM+co/5iG+j17B/60QhXb57rtsjUjIuESw1/wi9J5ZWgUZy8QJ7H2kuRf6smcXf4b8dWkQrdvg2
	D0OswDVKzHcSeSMd4BPv2dYqkkwvZ/IKI9MCb+ntMscp/CoWqhrGDpgV4JZBuWA7zLdDoarg49o
	0l94jTq66oDDIqtYV2H9f8JCHFqcRT8+ASdJLoZR175vQ=
X-Gm-Gg: AZFdTZdQjkGyKZG3dnRb0oP29NvnbJ+1ksEhxnxreNdgHRH9z+klfBN037kAc8ECBGv
	h3zBpOxw2j/ZFZ9hacxgH8alYdPLq/t4gZLf/g/W8cEjeouqYp9TgQlszRk1a9cxR54NnB8uE6t
	Y4u+EGZ5N1MNH7ZfT/Yu8Aki4TulyOhDOrBnpoLLCqy7ulV28b6MNieguSIBFXekhK+sJQejsAK
	bkHI0tX87H9ILRoCSHRz9yIOUcBFw44DLt87FC0OkB89wltxPHFEmQlW8CpItTlDZpvsKaxKJyR
	dqdi4+LpUg==
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id af79cd13be357-94ae6db2673mr385944985a.54.1797001714052;
        Fri, 11 Dec 2026 07:08:34 -0800 (PST)
X-Received: by 2002:a05:620a:410b:b0:93f:2e72:8389 with SMTP id
 af79cd13be357-94ae6db2673mr385939385a.54.1797001713617; Fri, 11 Dec 2026
 07:08:33 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-ccu-v1-0-3accc4b901de@oss.qualcomm.com>
 <20261105-ccu-v1-2-3accc4b901de@oss.qualcomm.com> <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
In-Reply-To: <ca83b1d4-1f2f-41eb-bbd1-32bff95e002a@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:08:22 +0100
X-Gm-Features: Aa3M54pWGmVnqPG-2RwRo57zvGF2S2bzesy6olmHYkfJSfwSqJ70a5t7K7K0OuQ
Message-ID: <CAFEp6-0V2iickyOVUXeD0N49mP5dvaF2EmqdBVbZD8JBKB=D2A@mail.gmail.com>
Subject: Re: [PATCH RFC 2/3] dt-bindings: i2c: qcom-cci: Document Nord compatible
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        vikram.sharma@oss.qualcomm.com, nihal.gupta@oss.qualcomm.com,
        vtumati@quicinc.com, bryan.odonoghue@linaro.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX+FlCB2aS/282
 qj2Gm54/wB7F63yXXwgOeDyKCzUQK3oQ5ylpqQ07CaKjJczk90xoJ/D0Uk1kcTyXjICtuFIxnst
 z3+RvuzUcbx1kWDV67cWU7pGuF6e17I=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c11f2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=OMsEkRIW3ffy7jh4DesA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: odLXBdKODCSbIhQVE49Q7QdtbfKKVul6
X-Proofpoint-ORIG-GUID: odLXBdKODCSbIhQVE49Q7QdtbfKKVul6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXxmOdOhB9+ljd
 kJ3g3WKI1SfRq9DNGCCR7FW1R45wsF8nhWm1amRaRF4oQfznlHcMeoSoL4oVoKO4/4LiCIYc2f5
 jRp7hEZF7u0XFzHh2jfFkKn3oXSL3DZ7uBtwC5NgS33a2NZO+O0xiBOYg0nptJaolqNgPIvBVAk
 5yInTxw9fGJv+2E7+Wfix2pAkPSSy1ikOfVq8i2qErOtwpg79U3pNO31j2UUbKSWnjyG0VT2ZTv
 oDyYdXcdmhg5IrLzq5VM9w1bXkqOktb+sMkI3nC9fpoErkFfNIml1adI95NpbhMSOTRlV9MQmbI
 d3ok6QiEe57zofhRo2ZaSastzNnUu/6QMu37xa7H8zsgsVEcB/AxLv0Spjro9Nz51keF+bmuk5N
 tO/iNgVxBJ0XPAq1o4jcMRfoeo3bwf3+KHVJb/33eQGo44b/8d96hQjjwNsMRvf79GM6r+PkkzX
 rZC6WzuDO3rKLS5/SWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On Fri, Dec 11, 2026 at 3:34=E2=80=AFPM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/5/26 12:11 PM, Wenmeng Liu wrote:
> > Add the Nord CCI compatible. The CCI is based on the CCI v2 core, but
> > is wrapped by a CCU. After reset, the I2C ports are routed to the CCU
> > and the CCU output mux must select the CCI before any transfer can
> > take place.
>
> [...]
>
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: qcom,nord-cci
> > +    then:
> > +      properties:
> > +        clocks:
> > +          items:
> > +            - description: Camera subsystem top AHB clock, needed by t=
he CCI
> > +                register interface and to access the CCU output mux
> > +            - description: CCI core clock
> > +            - description: AHB clock of the CCU wrapper the CCI sits i=
n
>
> It's sort of my fault for not paying more attention to this discussion
> earlier, but I wasn't aware that skipping CCU impacts bindings.
>
> I see there's 5 CCI hosts and a CCU next to it, all wrapped into
> the "CCU wrapper".
>
> Unfortunately, the CCU wrapper's SWI seems to be CCU_TOP, which starts
> AFTER all the CCIs' address ranges..
>
> Then, CCU and CCI are mutually exclusive, but in my reading of the
> doc there is a usecase (gpio control) that the legacy CCI is still
> useful for.. do we know if that is consumed anywhere in the real
> world?

As far as I understand, CCU is a QUP-like controller with additional
features for specific automotive use cases. It's not intended to be a
successor of CCI, but rather as a temporary solution until those
hardware features eventually make their way into CCI hw/design. There
is no plan for an upstream CCU driver, so CCI is what should be used
in mainline, it's a bit unfortunate though that this is not the
default config/routing.

Regards,
Loic
