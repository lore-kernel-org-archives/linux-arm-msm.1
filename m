Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548232;
	b=sYX35FSjIHJsDn68W0agep1Wj/f7u+4++DALzmTDs0hhRrs3UriO1H8kqkqTRbUjfry+
	 wDfGN8yhkvB2HxnbbT+5NMU1mAwt3ayKTZQqgolOcsa7adgH3tOf3nOyE3Z3+RoSOTlEv
	 cYejz4Y7tfV3UW3776vNdA8w5Se+vwCsbnrtDgH34NfVv5PkxnEvWDOvzSvdKBEe6lW4G
	 ccXuw4DdJPDhIl5IpULyChu5Ori4YN3Cf56Osg5VFyi7ANSmPprUiH3hkgIzqvj/HhNVM
	 9HqAZWlc6NiDcQ0+AkyJWhcsJq9c4wl+cGWEjzjKKgGnHazy6awgXe2c1k7DjZQcYTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
	b=rHO1IB0pPFpJqatN+sVKLuRWxXXQedwIpmOD9bv1lvyHg0750O/CP05JiCU6Q1Djbo6Z
	 OrQ7YKE/LaEu8NxlKEOOg97N6pjRkLGfrPHmAx2t6MRgYbRaDLdrWG8xllBuu4wI/+Yo/
	 LKFHpHI9bKEGvn/mEjx6J8TKv0hQXU+FqkvWnhcg9Bk46XpNUb6d4TvFUcfkfdPL0rQfx
	 zetuheGIS8xiPwGXImbeXrZkZ1pT/aaG0mOo+yeVcjiHcXdmIGZWW+lEcVZb+KxIysqCZ
	 1zKLYjmJFcRENUWQheflWQPtYqCXEJ+9GPGTAo7qe/6QXyP5LB2DqD0wqXP94csPCcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTRN0vzo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33C3606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E33C3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EAnKzVH+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JTRN0vzo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkaVk2931439
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=; b=EAnKzVH+b7bGjyWk
	6ToXn33bwcq99AYFrGSRFbvQexe88lNoW9oiCpsZOQTmeNkrBAHp1BzNyELm+YJQ
	vxilny+34SMw9L6KwLllpW6B4FKEfCbRpX8xu+mPjqUpGi6dxl+oaObwT8tGC7sm
	O5YQs+d5cvRSbnirFGE8OLFpe7WY/JlI96qRP+znWe5bSasZW9jZMSY7Hb8MpdJX
	gdq9I4S/HtQF2eRFw03fIAI9U8B6Ldyf0+Ej8dJFEJJxCXlCoQUKO7/TSwXPGESJ
	iuWvtZXQ2yfo1LBWHls9Iob/eeTlea8jzAyITgLvrS3H4HV9c62C7OG49ZLf5MrU
	UF5GXA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjbfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:43:50 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd652c0385bso4251225a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548229; x=1799153029; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=JTRN0vzofxVHWwEY+UX6ZNOIMfJze6G7Z02KEV1x4NZnHeCfSQWf0NoJLBLqT6G5P7
         KUewnc5yKV+m8JkGs+F0gzBfYezxiBwj9q8kSdSr6d/GtmyivWMOB/iTS5mX9xmBFCQR
         4YciRLGQhitRwcUXiDSnEgL6WDM6+6c0eRiqVimbqVvT/KEBOGJbwcIhfiI8athxm4A6
         TDZ9fRg53hPv5DNtF6375dh42Ja1DR107GZXnPxIJ3a0vhBx8oaw0wxXzxJRSSkKQkWV
         kqwOJAV16/U92MZGXjfVxDyXfcGDrzm8IR5uK2BpUS2VRu0R5dgUKy7/sFDUULpgmTNL
         GgXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548229; x=1799153029;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zRgW0XmB/dABf9Hc1EhC4NQc4d8lUYVRNE4Qynv5fvU=;
        b=t2hjDaFP4TYgEEGaiNluiBlkD/2R8CKRCaTaGmwdn0q/JtaaUP1CapbfxEJ2yoViZU
         zQnkvBmlJAfCDDywC3X52NeJzj0Ae+6PZSzKOMwefHbbEW7jWH+CuOLPMHMQYclb5bOz
         PF5GEj6d8AFa5Cyrn+Y9/dVQ3nsrmaqN6t4X3Jt8RnAMAQSYlvtukgqJ/AXYjRedcFPX
         Q1YFwh+JVwgtJSERuPLqKlxwDUO2B8uLYcurrJjz27x+ANzNSn380YrE681Yu+Kftccq
         IInpZP6HVoU8cWWzp8YIjRyBMZ6xQwhXM2dVjim8DuFK8mrqkJVR5ubd0Cuvo6BLkjKP
         Vb2Q==
X-Forwarded-Encrypted: i=1; AL+hErGHizQbDC3DjiDDdlVwXCUT85vf7Ajb607dT9HNcr30mk+519gES3e/6VdvjcufTbZPA/H5cY7n1tkW3m2n@vger.kernel.org
X-Gm-Message-State: AB4q+uFW4FI0l4zjgH2m+9Lbx0EtI5lgopUKIt+tb0CaWg8AQ+7mOEL+
	QYhPLYIcHeMIqj/voSzkv+tQpn2ctTwaaIIEb2hgE85IB9QhdpRIjVfu30s9MmfaMWNFI7+Wd4g
	FaYZcqtoVdgPC3ZQeHOWvuXrhgGasQapBBXBCy5851SthkBVE17VfkDE9Ya8CTms68sYR
X-Gm-Gg: AZFdTZe20JnrQVhrmCaxZyUrSYwt7qpOLiozxz56+NsHeZN028hJfh/tD52YSY21yFm
	nIV1vgI0DmMI4wDbrorxNXh2jzaDZwgHcP/iCapo+gPewo0Ksf3ZrexK+liGWaVGqsJkiigDWyn
	KSXciPU9+9apEY+OJS+qYiodxAEE2tOV7ywSJQHl5JQEuhoWT3zHB3QAR9aVaPda8wsXo/E9zBR
	eUMkV3ZsjnBuk+E1p/D7m0Er6nNTijyF7FYF7GsEoy00nTQsTTlj9CrIynXKp/PKVXld6fvSDDa
	+s8AOY/AUEJFVoAZyqf5GRhepPXDAiAsM2scDV4cTMHXYHyyVFa4pmps57140PNL84nLKI9XmZX
	wzzeq1WuYO/WNA/6JVXa/kJiomZ3QXp9RUQoURhNh0kyCVW88fKZOuNVqnAApyzmpKnkAmTWFWf
	pf/VEpb3GRGfouXA==
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186340085ad.3.1798548229440;
        Tue, 29 Dec 2026 04:43:49 -0800 (PST)
X-Received: by 2002:a17:902:e80a:b0:2f7:55ba:f3a6 with SMTP id d9443c01a7336-2f771d47d60mr186339885ad.3.1798548228947;
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm196147625ad.28.2026.12.29.04.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:43:48 -0800 (PST)
Date: Tue, 29 Dec 2026 18:13:42 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v9 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
Message-ID: <kzjnt3f2ucbflmjpszsuchb2tlh34ucwjheastxihrg3pdn7eg@rnbjo7o5bli3>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
 <20261218-pm8010_i2c_support-v9-6-d2559081e265@oss.qualcomm.com>
 <azOQDCIs3PovUFo4@tern>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azOQDCIs3PovUFo4@tern>
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33ab06 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=byeC8nSCOf91uNi9PnQA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: W5lukGjdGyfacfb2AJXmDJ_bpbH6vo07
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX3uCLHNSzn4Xc
 yBa3yoB4f1vX2w1kB/6mr//MQe9oZY6CEUcqAOD1d25k2lWEfMOyqtgWGobygarFJ/PbFM9dVQn
 WKFFWf74Ebj3/LVvVT63eWEKccxcHLO2GrhLy7v++GEdXqrVzsENwQHVCyen+j/9lBW9j554WX9
 1yHUStIYR1rTGkTO3AZlpXGsp9grDNviTp7zubSjYxyeGLhFDeOzblhD7nd38jZfHn4Mb2/dtIW
 6IiE3OS/RSbnqjvuCl/VugjmuTWYp+MwTqiFTdDqvzMWhYhRuLoMHHfY4ZSl4VSm0d3alP+QHAi
 3GXXFL51aJ5liA6TcmAt27e7dsa2dzUGjw3iTZ+s8SF+KZuYaVSdYnDHsLCH+g3u+df1RGPZZEU
 hnof5emoGe0I9eT0Lz1miwW/PKkDwpbeLTMKcWfBFU7qI3hsAzYMz+KiALsYwA0jYsRR15p1PM1
 LMrt94hklq3zLkuWAMg==
X-Proofpoint-GUID: W5lukGjdGyfacfb2AJXmDJ_bpbH6vo07
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXy6JYjaQESi7F
 fAvy9c5DoQXkllKpF6o7BQ1/yJMH4Ki+BFc02MFsX04fSLue4h2NWeLwgChHIuTQ4h/MGOLyxjp
 hOOyUinBPZXoADDe48d4wyTXPOeDDmk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

On Tue, Dec 29, 2026 at 11:48:44AM +0100, Loïc Minier wrote:
> On Fri, Dec 18, 2026 at 05:14:05PM +0530, Kamal Wadhwa wrote:
> > @@ -113,7 +113,6 @@ properties:
> >  required:
> >    - compatible
> >    - reg
> > -  - interrupts
> >    - vdd-l1-l2-supply
> >    - vdd-l3-l4-supply
> >    - vdd-l5-supply
> 
> Along the same lines as the interrupt pin, could vdd-l1-l2-supply be
> made optional in v10 as well?
> 
> On the Glymur-based ASUS Zenbook A14 (UX3407NA) and A16 (UX3607OA),
> LDO1 and LDO2 of the PM8010 are unused and their shared input is tied
> to ground, so there is no supply to point vdd-l1-l2-supply at. I'd like
> to send patches to A14 DT for the PM8010 that would omit it, and
> dtbs_check flags it as a missing required property with the proposed
> bindings.
> 
> Something like:
> 
> --- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> +++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
> @@ -113,7 +113,6 @@ properties:
>  required:
>    - compatible
>    - reg
> -  - vdd-l1-l2-supply
>    - vdd-l3-l4-supply
>    - vdd-l5-supply
>    - vdd-l6-supply
> 
> The driver is unaffected: it registers all LDOs regardless, and the
> regulator core only resolves the input supply of an LDO when it gets
> used. On the A14, the PM8010 probes and registers all its LDOs without
> vdd-l1-l2-supply, and both cameras work.

ACK. Will add this change, and make the vdd-l1-l2-supply as optional - needed
only when ldo1 or/and ldo2 are defined.

> 
> Thanks,
> - Loïc
