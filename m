Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106512;
	b=CoDrEfZ9qTLHk2ZJuGsc2RnnnBA1tmx8Mr9bc8hsvOcO2NRaTNOVDBdBI+Mq7uLik4QH
	 V0LEwdF/xenNxfbDE/jsPfcD9phKh9Pn2vx5ZuICu1E/m+Uk+wC4M7F/TiN3MrSfAxGnO
	 5skDFXVFwmK29NnPp4x23iB5JxqwwkzTdz3FFgTUPuMQkUN8nH53F0GVYcdqe6/2hYwo1
	 nh4qeaSVSq7qY72lHp5F7jqfoPU6JgKWVgBbi1lq4VfZ8JR7nky4S2uHsIFD7N6ZJxocr
	 NoDDEub27ofRoiMAXS39tngkSy8NkMQb/m6lIl2XU7oIDSroSSQOK6R9ENaDtzWq/wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
	b=olwC9PpvCca5TjMZmV6/bwDmRILrnqprbNsdK5QGKBlX//tMPk3HPvAXg82w7uFr4Mnp
	 Fc7FOwHifuizPpiG+Iw6dEmM8kDkg+2Gd6GSgE2wiTcLWUsXMskBDFZ/JQ1tvyNgQ3W5C
	 o8OWlZf+H8vxVVsQbHnivRvl7vMp6XKQy9in6C42MFWG7Wlmc7qfVIIk5kNJ6w1xTnRHY
	 oYR5oZgYBKyR3s7AZdLFV3b87AKwzyM4Qe+02EBdhpK0l2lDsZzeM5/6yXilVdELgBhcz
	 Jd+RYgeMZZ6M+e4w6TYQngnNp/O2FApVeuCEUsmbmqHTBE/aPM0ha92da4peN8Lv3GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrEN1NxE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NKfeh1+0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E944A606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E944A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrEN1NxE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NKfeh1+0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93QB51222294
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:01:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=; b=jrEN1NxEn0yGX/Bv
	/fLykdoJSp+s0AVrRFsKQyTQWc7YlDq0dL3vNEPyWAeBDa53CWTf3+mRSxC0wI3N
	C8gKYjPL6P2WARIzZXOVx2GiSwlHtlQ/R5jhoLc1Sd/JdWLHZX5kq4JOWid6ORSw
	rEkNKoTac3f6A1qHmKeNFlIS+TCQNFgEOs/WFKDWbfr81lupMRosCaC+dBUxI3YN
	JExNXFujBbV05Yxu9/22gRLQElHgFarCmlwZm/BndvaZ4dKg2o1yApulHnlt2LO8
	kvZlm0ETn4S/6cVPF2Scs80Wtc7tdhECHI2/SwpLcF7bldCql1Oqgq8IyY/PfS5q
	s6OcRQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk6f6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:01:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso1571532eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:01:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798106510; cv=none;
        d=google.com; s=arc-20260327;
        b=Net5lUfrCxKSItGvdSG8yzQHKeslkddqezqr8QsjRsH20WVRODRuzB2V+Kx8NoNdYX
         CNne3nTVYRvaBe5DqiAGZ5Zj7Ns6RUMEOqA4ltRkE9ReOXpjP17OaEawQ4wUxTVm6TvL
         /LqOMqxiDiAgAdq9rPnSLfCY3H5hEsbw+MVTv27lpNQ1YQwByRe+R1g04NGlYnJNbv2m
         WY1MK6OOTDXRoUY0nFlJU9p0jB6N892WYKadiFt3chL8p6CHEEq2quDkczo4KToEv4Mw
         PzrhIc8I3aNOE69YKIfk2Us0aoVtM+oHIHXpWpAjR5EFxc9Lgc+oD5JElyNZfXMdRXay
         V31g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
        fh=rANrN/3hk86umBrqUGW2ZzBMt7gwTX9yzOKnq8HOCOc=;
        b=lnxm3VClZTiPV0AHxVwRKTCFNAmZ19A7BDzPWZyAkVtuHiuBYwnXkN/wECUAp0O4FX
         Aq+y1cdakh/I0/4Gj2S/ULjvqemxIDPRq8SZwjNdbyJWF3xdUGmIjUkh2GIAEL7riTAI
         5ncO7ud2ywW0YJWCrWyyy//AggpBZSzbpHGb26xBjQKs0IHFmFxS20rb78JDcsE6JTTH
         7JhZ/ND18qZUhAmG9YoAcY3B4IvBCZbavUeKB9/DoVvG55H4KLQk67rpnoS25k3weUt5
         tURXlojj0SLrN+DRNOjzJclIOCvewYGhs5TNAj16ReM+XpNqQbFRCd5I+B7PTlf3BlYk
         t+IA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106510; x=1798711310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
        b=NKfeh1+0MYwY1jyrOT4r1YHFNigprislSfDk6J+ELiI32SPv0PJ1N/u91OqvPT5j8P
         EzzT6ja1llZHfc2gQHodLZ1pWkH+AilvMzK4nRBhV2hTgOcozGOqTzdbagPmhe5koOCb
         G1PxtIV/LKc5JSfM12yVJLW8Ua4+uhANHuJk391iaJo3i3UprIKHoZc0gcTEAwFf6AdF
         IgrPSBRHr7jTgnzEoEDhy484trj2kwLk3RKU2yV1e14UcdF23tbOzCD0v3d2Haqn9df0
         o8KMyWwV5IxOaAZQ4tT4XwrGEOLDiaxJjnhsuOXqaTGoLOJoAXw6nXhp99E2IbQ2Iot9
         jolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106510; x=1798711310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LB23wKNi4acmq+Gg4WoNEYAG/4hHJ/hQq0BIB4YxUYA=;
        b=XEtYzXeVtSCl18QRES4/c6GrFQO7XHwb9YlOIkodUDao58in/Af6vI/zPiXPX7DvEw
         MfnQqx5q4xC7fBqKaj6xBqJ+Qa8qa0PwCxv9fptTNM5iP+VIukuIbfCds7amt7x3BiRO
         Zkwp2irSAt0GGNGdbcrfDFxPk4Mh2gOFJmKqIQE96V0j1agl6PwJgIUMTd9jVb5z2/dt
         GFfO7QNYGJfhF6hooyljuaVVQ+rw4NAzX3PGV/MafhVZWM9scUo3nc7u1fu5MEEEX6MI
         JpNg+/6vK7/gq8FnaFEI8wUm95/gPx8P4L9xpvBuqevOlA9/LdQY8PGEY4LVnujjLrwK
         L5oA==
X-Gm-Message-State: AB4q+uHD2cdOPxsXtWcczy9H/aXAG4n0Q7WfTtAUGBB2egtRClbpOfXN
	AKtxG04CAoaqZVHcZ1gJqPR3yBgdvORTjKhmSy40UZFKMIbhQ7QinbS5c1CeH5Y61ClzjrYY+J+
	1gSVfpiXo41Cp58pvaLgoX6hkkO/+z2ErvWRQQwgHzyhoPIpVrrYRJkBb5/y8PZqeIG4B1ZS+Ew
	Q7CHTI+x7wHdoWKutheksYPPR62k7RBckTgSTNK5INDyM=
X-Gm-Gg: AZFdTZcKPvI7c1ddFtjkWrxF4d7LybY6P5+l2ZyI/LTVBGtINEW3Zl5hQD1EFiD7wJh
	daQQ27OysZyJLqxEqOXtqO/ULA2hpEyFkOSEhR7K/vUoMSxCCpDRARuGcwSbFe/j6UQ2RfP+QoW
	+P15S/bCHarP0V66U44kwlWz45RKnYm+RXE/tdkpGKkNySmHseQq2yOFRpdfPGTJ+h+g==
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr11430183eec.15.1798106510137;
        Thu, 24 Dec 2026 02:01:50 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id
 5a478bee46e88-38b27895f0bmr11430151eec.15.1798106509589; Thu, 24 Dec 2026
 02:01:49 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com> <sashiko-outbox-287146@kernel.org>
In-Reply-To: <sashiko-outbox-287146@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:01:36 +0800
X-Gm-Features: Aa3M54rsctZnhzFpqCOHYn9aWTWieAD4kBD7cB99X9QyJNgHE8xKNF4WFxTAw4I
Message-ID: <CABEgwVM4eQ5Rv5q+iF-ZVzgq5q8QMtimcfRG2NVJ5MdOnZjY-Q@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: I9j-nyCNR05o5mwjIisDGTv-N_tEsyDR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX/aI7zZtm/yi/
 XmWQBqIF33+yWjChu+V3mT2WGNhlSsKAM/31rnCVd04jToAD/ZKxPda7zyBuqHzVCwkRn+HsTcT
 hTTv8RW0c3SkbB3eG+JLDcmZeDCZDts0NBNExetip8jlgtGvQlYypKXqpp9ntKz5C3H9WRFI2V3
 lT9jFMxW4J5YJi7YPRvsLYoH+48OqbuEaBu54slc6UwxjWVflGurHK9R29y6YoRO6GOTY1P6fCX
 snrK0zKy/wDs8i2FkCqjpvApuQAdFQ8wU6FM8Xu7ro59u6cMzUlI/ru4IJknMCdJlQmyhhhMk+z
 Cze1VgkojgVOL13o79Id2GhW/DzmeAjf0Uku9KAYRRx8XhPnYN6ZccDADt87Jkic0s1X17nxNOg
 CHO0R8TbWVMxZ2mVs3uh/bJlPFDkXdNKCVHalGfMmDU8UQ7c+x/YSRYqr/YUPZZsERNYVwo77aI
 edzp45e7QSBhEtTMZvQ==
X-Proofpoint-ORIG-GUID: I9j-nyCNR05o5mwjIisDGTv-N_tEsyDR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX8chSo+hhtPtB
 Pjtx+fDCXeobi7GcZ4eblTWP4WPK5axhqU6ZIPta9TO4lHxrwKweZBK6/f18iVCpaHMeYk5qN1Y
 wTVcldWCx354qPQhCd3PNRsUpdEQ3pA=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2ced8f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=hVoKHIYN7EPUAyYYJzoA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240039

QCA6595 is currently only deployed in M.2 Key-E form factor. No direct
board-mounted configuration exists yet, so the exact GPIOs, clocks,
and regulators cannot be confirmed. The binding will be extended with
the correct optional properties when such a configuration is
developed.


On Thu, Dec 24, 2026 at 5:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip supplies,
>   clocks, and GPIOs
> --
>
> commit 77601b5c1cccaf8b2991d3646a64df23bc2636a6
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> dt-bindings: bluetooth: add qcom,qca6595-bt
>
> This commit adds the Device Tree binding schema for the Qualcomm QCA6595
> Bluetooth controller, defining only the compatible property and
> referencing the common Bluetooth and serial peripheral schemas.
>
> > diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca65=
95-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-b=
t.yaml
> > new file mode 100644
> > index 0000000000000..67b0f247a7ab8
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.y=
aml
> > @@ -0,0 +1,40 @@
>
> [ ... ]
>
> > +description:
> > +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> > +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> > +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> > +
> > +properties:
> > +  compatible:
> > +    enum:
> > +      - qcom,qca6595-bt
> > +
> > +required:
> > +  - compatible
> > +
> > +allOf:
> > +  - $ref: bluetooth-controller.yaml#
> > +  - $ref: qcom,bluetooth-common.yaml
> > +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> > +
> > +unevaluatedProperties: false
> > +
> > +examples:
> > +  - |
> > +    serial {
> > +        bluetooth {
> > +            compatible =3D "qcom,qca6595-bt";
> > +            max-speed =3D <3000000>;
> > +        };
> > +    };
>
> [Severity: Medium]
> Should this binding describe QCA6595's chip-level supplies, clocks, and
> enable GPIOs rather than assuming an M.2 Key-E connector?
>
> Because the schema omits those properties and sets
> unevaluatedProperties: false, a board DTS wiring QCA6595 directly cannot
> describe its rails, sleep clock, or enable GPIO without failing
> dtbs_check, and adding required properties later would break DT ABI.
>
> On M.2 Key-E boards, the static DTS only links the UART via an OF graph
> endpoint while pwrseq_pcie_m2_create_bt_node() creates the bluetooth node
> at runtime.  Sibling chips handled by pwrseq-pcie-m2 (qcom,qca2066-bt,
> qcom,wcn6855-bt, qcom,wcn7850-bt) still document their chip resources.
>
> The example shows a static bluetooth child under serial, matching neither
> an M.2 OF graph nor a complete directly-wired QCA6595.  In commit
> "Bluetooth: qca: add QCA6595 support", probing such a node without M.2
> pwrseq requests enable-gpios and clocks in qca_serdev_probe().
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D1
