Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112717;
	b=5fqRBrmqGxnSnwXQC0uUOVcdGXkjQr1rbWKdJvswlkuHT4ildFsTFBYjlcUFKKUPr0f1
	 cOKZ12jv3edRZOCagkRX+kbaXO6TDTKqF48pOFzCrwafLnEYcnniD8Rt1NWr4ZXm1cq5T
	 MffzQxE1mF9TUay/FnWops/n+5mffGZtzDseL1hiNpdU8H+36PfoZQQIag9CvVA2AQnk1
	 BOmf2oQI10HEX4g0Ngz0mJTMyzPaok9at+RFXwkSug1gyiC2h3tKg5CCXWq8Ga7tK8q2L
	 1hHI0et1YbN9AnFth6Xq4l+dGvaCwTFjGGdUuixpo/mrCAXCXbmQWXFUwL2KlF+m1qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
	b=hdBvWzQSuQcAfqGt8QdsBDhfwRwth5bWSigQEdJBJ+JjBDlS4+NN7tVzZ+r/khI5Di+k
	 3B8G63PJGKYQNha6bPmoHgwmZyMA57I1hwUTY3nmxxdbB/AMhkcKeUkctqXG3M0kB8NvF
	 sAw2D0hAUMO4icAC7HcXHcR2uVpCVW7SZUHR4PVYTTyIZEVuDx/B5Amyga9T9zqf7BLd5
	 R2ZEdCXh+DMCLrbv399HGGeo69wQAkZh8JQyPXKiz9kEThx5yGywBb3Z2e+K6RfQc+vKc
	 8aVZzF2Vn7EIdpqg8/94ULncPBjfx1RwhYs9yIPfCQoBDNjA61UEGLDR35nX06sDR8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVYpS+jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJ21bH5j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120F5606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVYpS+jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJ21bH5j
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaojA867984
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=; b=LVYpS+jqvttT+EZR
	VjqmvRCLIsX8dwSGVZkWrMJVW0idHuPZ5fhJ//om+0+8OYJizjlR0xSI2h5QCnGH
	yuYrB3l2febzD+iYBwhne9vLJAtvMdzJ37M18fZvxcdeLd87mWWWRhdpcyPl1bsN
	50zHp58origVQFnBV+JG4JhGpcTLr9uiLa90Dy120uYAqxN+fEcd8Iq3Btt/1ZoP
	0XDRmYU6cJU4Cq5g6X237SsywYAxY58H5r9FKHMaPaIwriLBVmvDzbY46CvfrTSB
	x2GuY4sALrqi0dJxYX8XIXBJiLaXwKXMOTg9U5Ftwu2CpnzMfkvZGM3orTgqjeFP
	ONI7zQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9h5p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ed4f0a7b0so2550381cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 13:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797112714; x=1797717514; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
        b=SJ21bH5jpGDZn8kBkJcpdFPtLebgHSQM4DgLPTtKyBIBH/Up+s0id8QcJmNypT7Ec0
         JpdaWCmtwXv7QAfTnxbGfY5Sp6lbxHnbblC/cXL9svBbOHF4m9iDfBzGAioWpJE4IhIn
         T6idKICW2/w9tfR8NJm7kYhemncQjFvN2VaAuGRH1nm+K8vLq/+rSVVCopfaO4w9XQFB
         and5s/WU3ueuLnn/A2BlxhGIKX00H4CWlC+Z2AqXuyUaToy8JAwdYe3oDA1TiE9k8+Qs
         dzYGvhric+9HKehuEpRy8+LC/DieC21YIRuz/ahAdrkBsi3Qt2Gt95Grst1Lqnymcne6
         rBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112714; x=1797717514;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
        b=roGmr1T24421HcubuVWZQ9GTb6ZS2/hxqh/mw5CMr28lFvuKurki1gn/r9odcU4V//
         0Z8X/BJQlTrWjf3t6EOT+v5ttLZseEf+kVVwkptfe7DNDf6WtUsSVLr7XOj9rfYCNFVF
         bsuk5K6Zsvrf9ERsIKwmX1Y8WEzfRzocTmmuc1YEag7hiA6abM2rNiErl5xyD8GSFaH3
         M0d+81knQvOc/h26IuZOe7rATfSxJK44L1r8atuCYE7Tl/qFKUeLMerRSpnPOSipL6xc
         tQMRshy87WXNXy/EIL42ERtiLso8KZh0u1PrSTERUqJ7SJiL3qVe2eeGW72naYmBySvi
         vUbA==
X-Forwarded-Encrypted: i=1; AL+hErHMHK/ZKC1YExqvTqh9e1lxKtFnDNDAXBwivA0g6wdGiwAkoaX5PTF6P0IHtmAjFrJU7uEApH0ka+btVqpX@vger.kernel.org
X-Gm-Message-State: APuU4Z87u/4TNYbX/eUeDN9YkE9e5N5zSwRx9cvC9O8sixy3G8/Ymbxv
	KfqhJF4pGaRU024HSnR/mx5mTqxQVbnXLW0l5zPyZCGYmi882RjVv03R90Lg6f8YYiqEmCZO2SZ
	HZsvkA5ZF3MPLhN0ZNrx96VVybbPW3fY2bPk91s+ErT/1xL4yojuwZrNyd5q4Jx31FwGR
X-Gm-Gg: AZFdTZcyYA79002b8S6MCT10cpXlGZbDpDb5cVzjROPDZvCXTqR3v0pT0swy5EshgX3
	49uEWIRU5cEr6TPm6q3+GSlYwYZpJLwch6oJNePh8ydLgpT8b7cIgVgi4gcNg4vFYfTGxNLac8Q
	GWduByd1Ge3apFHtj8B2fNebqaU1mpbIV4sJ2OeBNGQzKJKvrAgNCuZGvoY+DCrpLhZP5UUDsFp
	CiBT5KGKkHSVVywYU8awPlwqR+8SqiBnzBQJ9mDAc4b/wVmvfV/XGnsHpH+LU+KKM+F3lwCogci
	o4625tEeCGQ9dcAeU2QxRITaMG9Rr8lgR1tUDR7KBt8zoBZm4DnSjS35rtFKkYfkujsgCc55/yu
	2PvjIJ3u7czhlAfvHgA1g0IvunHuOWSNjwUuuCDUpy0HUDiqMaNAMqiWa9PD/FijCigU/9O9WoJ
	qk58oiOkfKGPYLH5McdOoNH73NwFk1JQ285R35NSrmpj1GcBd0x2pX17XFYb6KpQ==
X-Received: by 2002:ac8:5fc3:0:b0:536:8d0d:2d96 with SMTP id d75a77b69052e-55eab5822bemr36126921cf.13.1797112714129;
        Sat, 12 Dec 2026 13:58:34 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:536:8d0d:2d96 with SMTP id d75a77b69052e-55eab5822bemr36126751cf.13.1797112713650;
        Sat, 12 Dec 2026 13:58:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaa8d3sm335757e87.40.2026.12.12.13.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:58:32 -0800 (PST)
Date: Sat, 12 Dec 2026 23:58:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?UmFtw7NuIEplc8O6cw==?= Miranda <ramonjesusmiranda@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: mux: ps883x: Clear the connection status
 after power-up
Message-ID: <apgwxjb3l3wx6uxuk5srr3bvhtw4or5x6jjdxqz4neelf5yv27@p2gpmlbvat3q>
References: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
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
In-Reply-To: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX2Ks4oWJ0MFNG
 e5zQ+xE09TuRMptlOYvHI+hoWXyXvDlj0Und1k+t6jhqOBKPWzy1aMxxe7Pc7nmqQue3WW4GlJ+
 FPUIWHvR3livCYDB/dSxRB+oNMCRERo=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dc38b cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=DbrfgMBqibiiUJuDqIoA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: c8OZ64fDoxUoGnWv5kLpVF2eTIwPrvvf
X-Proofpoint-GUID: c8OZ64fDoxUoGnWv5kLpVF2eTIwPrvvf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX4VY7PU9v6/oj
 blZHtr9oWha2+6ootliwz+eeqDPJnJSHC0joBbllBTHLsA1Vjf4I0RI7YL+Lq84e5T60noXrDz5
 L+gRfnrZjSTD91GXagJY2zOugyDYYNMFLs/H4Rj220YJbX/wR3sf0TmhA6XLuHwwPDwLEofjx0E
 GSPS4YSwaJEcfT4plj7rxCj24RJl7wzSGKXFjmB8U6Qh5Y5WGW50Q84aWNFU6V19ylpj9Jn2E9S
 0U33u/iVx/pmq9zLt9knPcazgFyYvMnts5r7d+zE6KpVKA4JeHoK6ZoeHkqowZybzwXRRzqaz6K
 LD/5BJc7nZsJ7fGTuzUFfKvUrE7Y9LAaJCrvMwt7SXP1DI4CgMW+HEN5RtfksPDfmVvRRtD/Tnx
 fYJErODKqPikFUJ5xutiC8IrtprYsw7B9U9iX/IkVwxSHDBPpxFYOO/p+CfCF/g5SwaeABeV6Im
 Cm6voEFLbNMLTqzWnvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120087

On Sat, Dec 12, 2026 at 09:14:05AM +0000, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.
> 
> Write a disconnected state and wait 10 ms before the real configuration.

PLease check that it doesn't break possible cases when the USB
thumbdrive is plugged in (and used for booting) with the USB-C being
loaded as a module.

> 
> sweatshopking reported the problem on the same machine and proposed a
> similar fix.
> 
> Written with the help of an AI coding assistant (Claude).
> 
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> ---
> 

-- 
With best wishes
Dmitry
