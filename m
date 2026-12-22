Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797972369;
	b=Isec0aulldHsCgoRWKEFKxxoPPiOUtAZbUE7hLNU8FRNWLt377P8xC281c8pn2lvo0cd
	 9wsc9cnDkO0M1OwdIYeWJLigLrxfwfD38vWSBo1i4MeIbEBJ58qwP/m25+reaIB+AVI9J
	 FfhRfPc0hWEpFSIMBWSvTR52jr849Y1eqykd+hcT8NsufSL+g3+QFy84JK58gmE/mgv4X
	 6XLpUYnP8nDfBf7I4toPS+UBg9mM/FXnH0Nh6jD4dJW/CxddtC7kAnuzlNh0L7QtT+5dD
	 6hKMVhu27QxMQ9VQJihV9upLZYaY/SEXTUxI9aL9ZCaxtSKVDjOd+mQlkFaKUlVZfqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972369;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
	b=Hq0AbcEwLbfgTSIUvsna6UMfY3eFRuak2h6zdGNRDcSJhn/rU9nKWnGLm+QWecfxHsGs
	 qIB1shJKC1LFpeLx80NjhpqiZ/L8RPSOLGOE5ta6er0ireYdJvwtuQpspFifLx7jKbplV
	 pwknnV4U4druTNm0tmYg4Dbm6ECwU0s6mIN0tyXG6MPqw2RSXMYEG1hB/vzvxG7oP7WqC
	 ZmR0qoSXu7kN4lrQhcD9W4pimJdPSlRnLWJClu4OePa3Yth2vwpqbnjYjfmL7aKo1T+j6
	 p7wqUalHZcfZ1E65f8K8LJXN6mTqblI8xy1Bwk/wfjgoGnp6UzKqV+z4SNwb55/Q9+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DAD606A33D
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DAD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RDwfF6cw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWa40Bpa
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaPo0608223
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=; b=RDwfF6cwllEHPv88
	I9GyvRZRN2Bf8UZBqibO4E0uZuPaLpHWpKrvYSGX9Y+XtWWfgttB3/EGTID0iQiC
	DDiweMiapv63RhuccJhbUSTAjapxyKTM/KO/os4ZyJpm8CyJPleYBDmbTQrJc+HH
	ndoKSDk/tjt4cvjy1KikCmo55PYgbdPXtr6DSOk+0hNGyNSKDMV0mZzWCs/knuir
	JkuxEtD2dE3azJs1RQXrYaoNPOGRyd/7aZPBoFnQ7IE82VXqsKkRvvRNSV4b9kun
	gU3l/0ZvLAgeJcMvNQFTXpc7uW8QpP92VnM+cFE9f1tmuZ94+VpOzAUEeerR5RMn
	e3pC6w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac8r5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:46:08 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593936so228742185a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797972367; cv=none;
        d=google.com; s=arc-20260327;
        b=iMNee7frs41SKaCSO8jfyHXRG8tzkzFVGse0eJF/MVN72Rxsa5TYk8d8sHA33onfxa
         kbD/sjlvKO8tPOkR7F95YjBJrumoni7KlK+gdnNMr9eSYFyycucRNsH4UFIvZwbX0rc6
         b7WHqk+De51PcCpmqsrpSHY8PDha1JJCd8UjYcAAGO8XDriH3E9bpnpgnKQovDAP+TI1
         y2y9Kr0rmm5nsUXT3RjIkEgYjCsKXcnhthPwKj86N/zvKbKFkit7aZw5cF7voqCDQcTh
         zhHdSqMKJakec3nBaiMtz2iIeRgYznOfFEgqy5ih3K6KfrT2cYJt3zExwMtXjjaH9kuE
         fUng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        fh=9oYwVUp8We9No+aeG/1kJqz2irrhlbLezL/1Qj491Vg=;
        b=bH/Leb4n9yiIu81DHrIyY+5mzwi6xfDsvCJzWQp+UqOu7WSOYZbEPIROjKY1LDdd9j
         T+H8LGs2f9DI+e5UZRcSqLHpjsLFmqwSWwQz3v3ax0g29aGgit5Prd+mRkmYNwlxop+r
         SPhryCA5tQgamwxAA0IOKslTTHGq+VHfU38gAErrrELz9srvKCCnmceoIE19bSdhXVpW
         is8JzoaZjt4uHnQ5CxarvmLxt6CJLFwjVOHC2OSOcotUmAI8t/0DQO3+WLiAJX5sck4d
         6YFcJ0r+VJBk/HHBhY4pOMQJ4l3UHgDaOzoDXjLhicAPSg0jqPV6mKzul9C7ixpJYAuA
         KCQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797972367; x=1798577167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=hWa40BpavTg69rtkfW1Z2VH0lTQj8PhQuQQw0jY34t/Ugm/fRp5nlEFfOjgwa4N3nF
         VTdBDJBWRjMDXLoEuE6T99PIwDa/OLqR/LD02ftB0nWm0atoPKsZ2Z2MiZXkEmVUInIp
         fxTccNdqNCgj/Ww6G4Z3h+LWJGADy054/lJNyiZ+9nbfA/QOdACCicJCIpXjfSB0SegC
         hH1DPfuaxZzVdYuJm1N/PpXQIy61UA3XQY13gSh8KlpsPEN7jXmLVcXB9Vtlpkw+VwW7
         l94JfubWdfHJbL7Y2fY0pH2GJYichlBR5iXpxCw5E/pB38B1oACej8W8qnjeS/ZkMt9o
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972367; x=1798577167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KBsxIQsIkZOZN9WKs9cSHkeBTBxGvZz3vd74skoDaw=;
        b=cu4nhroEsEed6Bh/ab6KT+crD4Hz3XaDHXS14Ll8nW7Hne/oDpE5CGP9g3BtItdnuK
         zFpdesmtcyhb3TPqWF81sMq49h10DGLk78QoIK7tiqttE6+wqXARo2CH2KPu/mAudggy
         S4UqwqPUOKGM0wyC8Nu/IKsXV4ZFOgmoizH3dsrZYaj3JvSVwxUPT+ptgezMr3qJc8Wf
         h9NOqCRpio7ozzxvQqCF6IIyn6Be2psyXmZQbEOPlgeDGOKFlcyRKzYhUzhEgz2/tk8p
         vjVC01AXS/+u8eqvQMcpsmx8ZHMJezPuUjlddWIcv+O7DMDryrYlO58Z2pQH77yR9Dpa
         oFGg==
X-Forwarded-Encrypted: i=1; AL+hErGVLoX4zO8SWc9spY5VK5AM6cQKzZVBkcCpQD+Yuwo/tii866hYtM/CkznCzhNvTFXsVU2PEY14QtvgJVB9@vger.kernel.org
X-Gm-Message-State: AB4q+uHEgBzeggSdf0LLtsb5QwFZILsrsTQEu3v2cn5GukFl3whs4bdh
	RPSbkDjbbVXKA9f3kpJKghRffWAGpXKKWbB2P4/RmlesY38HUid4km/kMD9/FXhxMuV4dfFzyv8
	6HsNWABRBSk+CtZex+ib5s01tL34yMAFByyEImz1jb2dwsHqHM/97VrEwCnjhdwx7LsD/vwSW46
	LofzAAA+sFetefm9oQ3OW99Z1V1nO+Qg9Cou9sNdT/nyw=
X-Gm-Gg: AZFdTZeNo88yq5eBW6fY0nBGg8sbJ2qxJM1KKtOPlS3jst/kM3eFMCCqeUUlNQa3S0b
	oUnUtm55nSOAbKFN0WAECPnoCCFsivajlNNuuTxi8PVVchx9DQ092SuCBikblPV4wQZWf+8pZsL
	4KfJrrrY2/9YMlrzyzqPwu5afpnZgkCbjg5GbsTRT+kT7965ZJDdkeZtcOZD4w1EMBtJitjm3WK
	YiSe+1E2MhpaqM4Ujj0B2NmD6eSq+kDzeCeE/1hB98EQp5w4zg09lhy/OosAXLB8WVlkcyhIfwQ
	xC3f8e0ZQPwMhu2Vg6Lw8e8ckO0/ml2fCzyU6u0=
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id af79cd13be357-9562b83dcaemr617200085a.38.1797972367295;
        Tue, 22 Dec 2026 12:46:07 -0800 (PST)
X-Received: by 2002:a05:620a:4405:b0:953:2649:e48f with SMTP id
 af79cd13be357-9562b83dcaemr617195285a.38.1797972366805; Tue, 22 Dec 2026
 12:46:06 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <20261222-msm8952-camss-support-v1-1-a709c141d393@mainlining.org>
 <179795397462.221401.4069527757164235286.b4-reply@b4> <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
In-Reply-To: <c5d37b8c-6495-4bfa-ba48-5f9178a08749@mainlining.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 21:45:55 +0100
X-Gm-Features: Aa3M54ocHuAmFrWThBkc875eA1MVjbChwRfYTM1yRw28C4R2gQTo01pvSJ7IcIg
Message-ID: <CAFEp6-2-jMaT1JXCWXva5Sv_rtu-FSMAR3r37FPGEvnuH-qH_w@mail.gmail.com>
Subject: Re: [PATCH 1/9] dt-bindings: i2c: qcom-cci: Document opp table properties
To: Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, "Bryan O'Donoghue" <bod@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 1d09v29JtvI6L3P6PsbbfBS2USerYh-e
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ae190 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=OuZLqq7tAAAA:8 a=ukP0vH8hnOSFVnnFPhwA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX2i9yHi4dz2LA
 0hfdWrtiNx+EQFsd9XoHVM/zwtucT10/vwGSKzq/f/taXz3/x5BfLFcXgfl++TGQbC5OLUY8gIi
 g0Vbr/s2kjucYsB/lGFBN+g5x4Yjp4ulLSiaGDSz/WpbjFExyvqQZcYuoMwKzvpEI/IRJIdmSGY
 BO1bTVOaKnlsEkFKyEJqjD01ek0i4pBje+kyCNNSlBaFUXNEYtrRr8wfGr4uE5xl9+ZU30kgMzA
 /pJJwFyZfhB/hnhwpoI24BMqDFbJbFjN6gsKpB8e7CoNu5YxazJPIPprW6xl0XfJaIXaGZVSC3p
 2za0z8MofgKlEli9Iw40FjxKWnQxF5ob9W5udrZEZdy2v8UMOj1grcoULjO0k1GePwt1HRbshyl
 7S391xVWwkYfk4jzAp1EHDM+ZLxSeqg6erNOhGvXeGwht0oII897xlrcGgOSi729eiAOQq0LIHC
 ihMLL0TX04Ra3cANRGg==
X-Proofpoint-ORIG-GUID: 1d09v29JtvI6L3P6PsbbfBS2USerYh-e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA2NiBTYWx0ZWRfX+NvMyT3KH/vY
 9Etl1tCgOtGwFfDMJvS0rc2n+UedrO7psjFkWIWeTkK2r5q0biYRO14tCtiLIH79m4VopYxSYFC
 ZELZlzVEhkZSXMm0yDGepLPvPUVQ2Ww=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220066

On Tue, Dec 22, 2026 at 5:47=E2=80=AFPM Muzaffer Kadir
<muzafferkadir@mainlining.org> wrote:
>
> Hi Krzysztof,
>
> Thanks for review.
>
> On Tue, 22 Dec 2026 16:39:34 +0100, Krzysztof Kozlowski wrote:
> > On 2026-12-22 11:16 +0300, Muzaffer Kadir wrote:
> >> CCI support for opp tables were added in this commit:
> >> commit fa1eb3af12fa ("i2c: qcom-cci: Enforce the required CCI clock ra=
te")
> >>
> >
> > Hm, so how was it even tested if DTS could not have any opp-table
> > reference?
>
> I can't speak for that commit. I tested it here with the OPP table
> from patch 8, on GM 5 Plus (shamrock).

To provide some background, although this was not the primary
objective, the mentioned patch does indeed introduce support for
DTS-defined OPP tables, as it relies on the dev_pm_opp_set_rate()
wrapper to set the clock rate, making it DTS OPP-table ready. However,
dev_pm_opp_set_rate() also sets the clock rate when no OPP table is
defined in the DTS. In that case, the available OPP rates are
determined directly by the clock's capabilities. This is the
configuration against which the patch has been tested so far. No
DTS-defined OPP table has yet been used for this purpose.

So it's important to double-check that the CCI bus frequencies and
voltages are correctly correlated/applied (e.g. by inspecting debugfs)
in regards to the DTS-defined OPP table.

Regards,
Loic

>
> >
> >> But wasn't documented.
> >
> > It is one sentence.
> >
> >> Document it so we can use operating-points
> >> on cci.
> >
> > Explain why do we want it briefly. We do not accept new bindings just
> > because someone sneaked in via driver subsystem without review.
>
> CCI needs 19.2 MHz or 37.5 MHz depending on the I2C bus speed, and
> each rate needs its own VDDCX level. The OPP table describes which
> level goes with which rate, so the driver can request it.
>
> I will improve the commit messages in v2.
>
> Best Regards,
> Muzaffer Kadir
>
