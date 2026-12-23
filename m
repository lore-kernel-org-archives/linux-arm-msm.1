Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033562;
	b=XlvM//lJ8I99qjjesBbvU0vk7IlnA2uq4kQvIrPj2VIk7HiA3JpmvFhATSOeP9KYQk4R
	 hHvZvVe6PV/rR0c5wuA0zcZvgGg0idvLz5yEkESAx5tiDS7oOwvFANQfTg5xVzumjKjQR
	 n4XzDxMU9VrUpCtB9CnW3/JzrnWeykI/5GpFiPBfuFWRSPe1xvGxd5RNdwQnxM68NqV6G
	 9QBk6+2GaWaaD9LOUAyi98jW6VXf60gwpLx8LgrqyhxKkM2Iq4XTJkx1kA9yIMHk/4ogg
	 LuDQIFUrs7AFdn30hVmIKAMyHjYSBVcZIQ6PVP/nC8+We58oOtyrMfEunCtnwvVD2zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
	b=01lreCJAPZWUsxfLfEYSnVecJJVslZshSl3Ztdo0r19nk1XtpaGj47/0kDT7/kzXayea
	 CaieHhwLsuDi5CckSU7k1Tef8GtCT6hQ60j8bDRzgNIBkM+27RGkCghJBfMfDjuUhZy4Y
	 lDmz6sWdSdLfV4rmNQoifEwRoCGo0Y5Qv2FhEpwjwmexuztES/79HU5okFlLHYFUDC9jK
	 F28cUanIfPIB1VPPi31gPgya9/nkRucxG+CtbeEHMH84JyUmRigK9ppj82ukU9aPdbP/p
	 yfBfuOxbo0TxvHORKnyBM+w/9zPjTbV3FoVdiRUoytLtt7J4hNkIUxBHPeR25KjJs5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3LTUKbA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5DA1606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5DA1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3LTUKbA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaCCf3688593
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=U3e5Dbj/zqgQNTQLPezCf9ZK
	b6zxL7GCfL5fecP3dEE=; b=OU3czHt8NhLqUCTlzmgrtddDshBEbByP3SeBx/kt
	3qsP3tIekYFuczKJXd7FFjTOQ7IOMwRnUb6ouep2PYVMklAfvR7MdF4AHldOPMGm
	Kib9VlOsyeSCKND0ckwuHVuN1EE/iEc0TtRvAosz9jMOVWTfd7+N5KeHGvCRyRf9
	NhrUY07u+or1SSGs9TT9DD3zpGAQ8gKlnaIzHROKFU5XEsjNe4lom0KE/LoTWMd2
	EdRGmqDhxMnJa4d85bRaRXfftdXGNUxxl73xQD4mrRZLwrwG9lEOR4vrYKLW5fzD
	E3enikSjw+ir76w+ELL5+SUx8UlSnwXhyMLs0CBXOI1Evg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3ys0hx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 13:46:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93cb7f9bb86so355600085a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 05:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798033560; x=1798638360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=N3LTUKbA+ex4ynatxMyxrQdovxrPL3zwZej5jYrySuZHQDaBvh9Upub5pnFVnKRZ6K
         jXodBHl7IkAdDGHU2f/GyNOeeJrCIw2xwxuRxfvzCEe1G6+eAKy+leEuvs6YMBvnB6q+
         cQKA/jHs+ThsyCJt2Wm0pp3LeyM+x0ibnh0pFes1KhP3bsEkAiCXqWclwTWrLiOKKMj3
         KeIitLueLoEnNHwK4QTRZ59GJXXI+3HBt1KQDAegDIKlUHjDs9tZZgdheYNG+CW/gLZB
         muEYc64CTQTbh7dFY88bumuG4aMXt4vRbDViMXjjckBNS8OVuRwPDlL+LTj+JLGAdVL+
         R9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033560; x=1798638360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=UT4vouLRqpjiyDpAi7YCyxqBju0zayfloAnrevxqaICRlJrC7CjK+bplGIht92vZGM
         HHzT0IvARu8wGSvmAoavbYiF8P2oAbR0RB/M9XMo80Fggow4RBvFRpwHNxgwsXEAzOWo
         LSEtq9wWJy/KTSgxjgC550AYGWVSG3AahHoCet57B+bayYmME6LaoX6/xCT3xUlb7MP8
         9UmsCc/lv8NzzArup1noxeYWxodEbqAp2lA6vrC86HaCorQjuQRaDjkUHWisa+eDINuZ
         lPKRu9zl9ODFVjjA9N4EpiphRBLAM3tJOkpRs76IFCB2xY0GcQOJgYV2I9+ja+vUOo2T
         xhxg==
X-Forwarded-Encrypted: i=1; AL+hErGbZTdL/4xAnIjHtxSjS+oVqks9k74qVAroC4j36GUBthzszRcvKDd6CBN7x6P/ADtxQ9ityoyPlH64rSqA@vger.kernel.org
X-Gm-Message-State: AB4q+uETpnIFDsEQpXv0Kdx3z9QQqOI2P0Zeqye0RZIpSoLxDgEV2YhV
	994lolG/gi3E3kchxph3N+3tTzMg/HcXZIQZbPOcMYOtDK9lq9rtHPkbRWTQ3wJh0XPZjs65z+Y
	7SS/udf370bFYvkKVfs/DDHCDXotQnAwzQsR2YYwoAaxR1THAng9lVIBHEp4QkzQYgSFc
X-Gm-Gg: AZFdTZel6bz+UjPtCClzPfrfV1Q/P/3WDSz+UHellQBFc6qnoWiBm6IVBC8YVruqJAb
	jJBXBhhGeS2wGl00/qvV2Kgri8DW+JJ43BJkJCyI5PrwFXY/Qmw5mSSG+HO0jXuMRWoa98/Nc7m
	91rw4E9LrJD6l7I4pvd0e4BQpOv6i+zeb0Cpkyu/jVQ7cernhBPUn3gybqz49BTFUSAP6UBOkXg
	gV7WDS1Qe5tvU1QpnKs0iuyKDAfVC9X6xu1DmH75cmyihPDG0q+YIxB6EgdDn0tO9FniGs3p4ZY
	NaiWvT523KaFaxTpitfd3rMCFiyQyqk9o5zs7Xk+k7IkmALNMFNhJRzJllEnDEz0Smj9OqKYB9p
	kgnTCy3Ho3HDKGmXjOChcOU7PGWIGXCb0zvM73vCS1aopfhYGuhDBAl50HLoVe7RiK1YWanM3Wb
	tXUs2EAwYXrTqJTQ77H7bJqBrpMfLgndN2Zbfv69c/RqDZ5GruW5mk6fWettxKeEcISeOvNYdF
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007654185a.53.1798033559768;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007647785a.53.1798033559237;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada1c7esm31816711fa.8.2026.12.23.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:45:56 -0800 (PST)
Date: Wed, 23 Dec 2026 15:45:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: EMCP333 <emcp@enser.io>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com,
        joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, ulfh@kernel.org,
        luca.weiss@fairphone.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        m.szczepaniak.000@gmail.com
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Message-ID: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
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
In-Reply-To: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Proofpoint-GUID: UPNn74RspVcaZ0BbkAbR18lF86KNrUm5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX4tlzC1JXWLIc
 I9WHnGiYanzIpJ/RvXwu6as4AADchLv+9mE5hInTS3djXkDV0d/m+DqE+ZmZ4vVowZ/qzDIzR3v
 WLJkhkaalbvtjhxhqlXtHHfdx8gky+Sdxyuj6cyMfQtzjkB1bw7M4kC4cr75kpWI1O6NqAmMVF3
 xACQ2cwMDpsSiz1j+h972Wwi50bODkOKrAdcroiH0Ly/6hK5+HQAeERVxbCj5TOI0CGtRXVSp8W
 sthYVKE39B8bAdfSMQwtFkEcBDsTrAJLemYlgVFeobhcx8m9RXHFQL9m6/2xBOVd9QxTaE2wnZE
 kHmsAo49wNcPgTnUziumdeFSIljTsX9yviSLoau2Zz1wzzPro5uapiYsaSM+GnY4zEY5xEI5QEn
 TUKKh9UNGjtR16lHCyPbDFzXP4RyxjM8l/6xrlQnnXyf5LptZfOGSFsoD5nMQowXSHWv3kHYBKV
 Iqu0k+kAlqvAJElPOew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX8VYm1O/+XJ1e
 jssb+23gp0s7adr7F48798Vc5Oeo5A5d0O/mLxp/gX1d2k+lER4zEY1om5qRcZPj8b/tQ0EpSl2
 J2HS2wI2XaHQO9gLcK9WUWGvxt+CMXw=
X-Proofpoint-ORIG-GUID: UPNn74RspVcaZ0BbkAbR18lF86KNrUm5
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2bd098 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=URf5bIb_Zgx59AVafXUA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230052

On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> Hi Dmitry,
> 
> I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> with next-20261221, your a3xx CP series v2, the GPU enabled in the
> hammerhead DT, and some unrelated Nexus 5 fixes.

Thanks for the test.

> 
> Display works: the DSI panel comes up with fbcon and a Wayland
> session, and it survives s2idle (with an mdp5 resume fix, sent
> separately).
> 
> The GPU works through its SMMU, but hangs under load. 30 second rounds
> of glmark2-es2-wayland at 800x600:
> 
>   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
>   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
>   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> 
> The GPU SMMU reported faults on two occasions, each followed by a hang
> 3 to 5 s later. The first one:
> 
>   [ 1142.074228] *** fault: iova=         6fefc00, flags=0
>   [ 1142.074285] *** fault: iova=         6df9640, flags=0
>   [ 1144.944635] hangcheck detected gpu lockup rb 0!

Please make sure that you use the latest Mesa, there have been several
important fixes for a3xx in the last few months.

> 
> The other two hangs came within 12 s of the second of these, with no
> new fault. After each recovery, adreno_idle times out:
> 
>   timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682
> 
> Runtime PM seems to make this more likely, but is not required. In
> earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
> 0 of 16 with power/control=on, but another boot with power/control=on
> hung twice without the GPU ever having been runtime suspended.

Interesting, I'll try taking a look.

> 
> I have not found out why the GPU accesses these addresses. I can test
> patches or collect more logs.
> 
> [1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
> 
> Thanks,
> Erik

-- 
With best wishes
Dmitry
