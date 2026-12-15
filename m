Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342806;
	b=oX2VqgsSx13inPlH72+JoEpcbCJ+T4ltYtT144CxXe6f5QMq5Ier7M+SJU+idKSrIhO9
	 lZExStNNYtt3+t2IsafMTY5EZZyEUtUXWAP9zwdHah9PKAfIE0eD3ikEJyjHY3zw/KORU
	 XkgrsjLY1ak42bkuD30HBEwUiYT3mcH7F82u2NH9TJ8JoX+OZerg/Yz56P3Lx/Sewixau
	 CpXvRn9vA0pFiqndngDBT4gbBK+Tf7Ko+ky3jds9k+YzjmaT2/evx3NtvqFZCunnPQAW+
	 sLJOzzl5qwCB1XUYAk9IgD0CsbG46aTso4nSZ2UjScVT5cFvXafGMNIZdrC1cd1s7AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=;
	b=EHv0LbW3nLiHwtjgujucPa7ytC37/FR4wPdT5CZIkGglW8GeZD5v61BPARMTmiZykjzq
	 UdszbwYcEUtItzxxHbpdpeYtkLk1gJOWl99oe0WYu9dk9gDn8Rb6xj3L80gpU5KGH6VxG
	 elZ526+VjiwkC2iQnBlk/nJ8w5m73586M415ZwVn77v1xdt2wlSSvjbw8YK+q9nCzLjHy
	 yxvcRMc2/xPFehPEo9/Ccg+Fb9l80SqsMO0v4BFm/nEdjmbNYcFiEwlLY0xylfBXpZyfO
	 FPUMIRPSiBNSkKYsAk61GQp02TP+yxocp59lMcUpVtlRl4J4YaffQk1srr49KbBg+Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g7QDWJoe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YXJ4d2PL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D26606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D26606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g7QDWJoe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YXJ4d2PL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1d5X4090949
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:53:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=; b=g7QDWJoeTZB7jF6R
	jvcQHhDSG+LiGPf6J9J2ql2fymeJR4ucrrU8yKZ1604lJnwozOIRwM0Dv5XI+Ukd
	4BmIy1iIU7LQezQj4EMe5PG0j621Xxitg3LAHbJ/vpdHS6sC3GqPnlwYDA7guSIz
	lnU6T1umZJb9WYlav+kOm8ZW+af8uyiLNrl+tBu7CBPWoe5sj2xjyKONRwbT/VS/
	iVB/SSSLD5bfF9qSmCE3kIvElfTnuo0kTt4Z8KdsOgXXSuE7B8MoOL9ZCNrFhuiI
	mGV3wHxsaBWhGN8GCkOdm1Q6AMurN7ckLHOQpFn6KXY3+nDt5Y7fwoOnzYA6KeGh
	Z3TyCA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbnpv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:53:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso879091cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342799; x=1797947599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=;
        b=YXJ4d2PLAvSMpqLwOXckxHtpKUI7LtNEsEMmqC2PY4RfeFQ6/+9m8p0xLBrI9Qwwm9
         hlrxLW9eNx6pCNtGtqvc5p+XOpVpE4ZeNf/516AqzyInGO6/GL60rDZSwxjduCgKZu0A
         ybhZTnMZBavVujHkVpdatpv1k5xjEM9I50QjJxz7i8SNu6lQYStDCgmv78F1CcvuSmwl
         3u1PSJ6MgERhf+DGAcbRKANihcieVwqZASPTrQdnfYQdNVBBHjKJ4KrKAx0MW+VEgSfl
         XUT2gsSsA/RNvfn0fvsH8DyPKSleQOYXZW3zYKMTP3R83z6pLu7WP/9XRSO4YciMCMjj
         68dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342799; x=1797947599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0t66+yKw0ac3hENEfsFEWRUEYx7hKpA7vLI1QPnoRTc=;
        b=hZRm2ZjGwSZHS7EJ2SaqbHhvVSPI/NJI7Mfxmq7GvHgOlfEehhUwZYzwThI+0gAD8i
         enkFHeIxVqOzdZIQKVzgfOrqWWgDA5VeGawoKNr77O2loMihoWWhzZ4cYg+Ps4WRpAkj
         ifCprmkR5NB+LF+933IBPQb6oN7yJ16xj60EtsSFEJgTCS3UpZpsz4AViZBiB2qrtDvG
         vl514I6rrXwdDeGgD+XiALBjuyUBzlpoRcPSSK2hUdkGJf8QvgLCHa5um5Eio1SLaU7c
         Rz3kLmpS56DyAqUcu07LzGQYw3xXAZvFV1pNPKDn4vrg2sLN42a3d+F+lOscnY8rVKBd
         NZNA==
X-Forwarded-Encrypted: i=1; AL+hErEbnjSbeJCd1CPx/TLjNzgaWQl81UePfSkL6iogFVVlpf3NZ69XFs046H92P5xqipo8oF9YuY4oLFsWOAL+@vger.kernel.org
X-Gm-Message-State: AB4q+uERz1GbNHpNBGyktfy+pUSEjClac0/DtT1S6pk6lBhExxNmE+wu
	JsyoktqmREgABCLP8fBowH3+B2zFJZFbbUbKsjJJHHAVhgaYO2nxf8L9yIJroS/AqDegh0wqrMJ
	kKjy1PmfY7hyKO9ziHO4uC2DmcIcUrFK2c+HLXmSot23CzwpYCauR/ej/XtXZ4o1POZg6
X-Gm-Gg: AZFdTZdnzbICTUPI6F08gehD35AsN3DsfFOcU5MuQOSxc87jrJP4RAgrmJyk1T9l/S3
	9oZ+sECwys+bs759uaMUmziuP06h27aYn8TFQ3iKDLo4sELU6MzXPkBbKbVOk5P/yyJWpjyc2We
	xSuN0EvrHU8UY5UrG5QNd6HdAC7baLQSzp5PhpsrfAIKN8SIzn/UKHbR5BevUT2kzycmSqfQ2aA
	q4Z6vV9TgidAjDmp7mp0xK89zcw/66G7X7liujtI5sj2RBvoxCnWnGuulAOue3GDBScmJzf+RwS
	NDO8PBvfjPmKELqA/fYqFaxVnzSmnNUGvuFlWWrWaFY9yOSkT1yvd38F/p8F5+YiPnojDOjgl4v
	iZsWcBHR00hhDqX6dCjH+ijvec4xITcfwHC0sa0hgXB7OM/YOgGfRozstdIIzdEo6hhEaDx0=
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr179712501cf.3.1797342798533;
        Tue, 15 Dec 2026 05:53:18 -0800 (PST)
X-Received: by 2002:a05:622a:8082:b0:55e:adc4:9db9 with SMTP id d75a77b69052e-55eadc4a210mr179711761cf.3.1797342797965;
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d5395sm63225966b.78.2026.12.15.05.53.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Message-ID: <0b411bc5-4f3d-4358-b435-8fff24ccb8a4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:53:15 +0100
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
Subject: Re: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: support wakeup on
 attach and detach
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX4eeMcg8r5Frh
 WLa37JObSXBzYS/mVWaNHPUv/tnBcfji5m4GpLZDFuEaDMcWWbSDBGXwa1DSpdfj3iCOV1KmDoR
 8pZUPeaUu03zwjsQPpxwSvvPJAJbTLQ=
X-Proofpoint-GUID: jGWIQTc9i0LxmMClrqZmsMysRbg4OcGl
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21464f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=y2VP_RHBjeeOjCUYa2cA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: jGWIQTc9i0LxmMClrqZmsMysRbg4OcGl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1rozVQLBh2/Q
 jYvsIwKcR8UhtB4B8OexIwdHIMis3tp5S5k8iBvvl4pxc6BEnhdndSqM303WwuKyRaSzaURRXPs
 4gBTTD/1VHSXLWsWWI050y7ne44BaXaNlPiZ41UK0dLLlWy5Z2ZXabTJkSAeJ2LUYbZrhYBtA3p
 Chskv+GWuNCdXeGqf274bO/SgnovzzUJ2Ny8XDtd2bx6zddYTXaXy9GUPT99RS6Y2vvcd9rjuTI
 CzwYwXwS6C7+lKRXNe/bSKbEY6n3BMKfxyaNll+7Akx37vRZaygMXGOGcPhgu+iqiFrxjq9w3yl
 IAatLajLfIO3Wpde8fdc5vZ5CmhUME6GwoSqGGdoDwv5uaDClOxsibpunEGz1r5nLLs7utkwWlF
 cG/y3OMq2QA4vqNVUjP+H8FT+HZ5WHsAuk/ParfubevDPkuASd3OZUM+nRAoP9WW+XwSfsz3QCQ
 ISiUgdZSaYikshTAKLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/12/26 12:19 PM, Vladislav Poplavskiy wrote:
> spmi-pmic-arb masks non-wakeup interrupts across suspend and clears
> their latched status when it unmasks them, so a Type-C attach or detach
> during suspend is lost: after resume TCPM still sees the old state. A
> charger plugged in during s2idle stays at default USB power, as the
> charger driver finds a BC1.2 DCP, and no PD contract is negotiated until
> the cable is replugged.
> 
> Make the port wakeup capable and, when wakeup is enabled, arm the
> attach-detach and cc-state-change interrupts, which are wakeup sources in
> the downstream driver too. Wakeup stays disabled by default. On resume
> let TCPM re-read CC and VBUS, so a change made while wakeup was disabled
> is noticed as well; flush the CC debounce first, as get_cc() fails while
> it runs and TCPM drops the event. Report attach and detach as wakeup
> events held for long enough to debounce CC and negotiate a contract,
> which also aborts a suspend that races with them.
> 
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Sashiko has some concerns

Konrad
