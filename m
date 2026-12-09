Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821601;
	b=fJrEE3uaHU3pdoJui7cMreK57y49DYYri5TBXJQt+gjYmn4nAGOVTGcbjLJsPwpf9loC
	 NaLsidntqqtJG4uleDwdGdq0n1ryrhtWiWfroVLQykxE/cFdB7JZ8bg8lUDQgDfHrNTFc
	 ooylXlci/W3w9TwWMsR9gttj0GQ8ZH8XUz+eji+3ay56CRJZOnJQU6D9T6i0imxmWyyOJ
	 jnVYDA//cEq+9unsqG5z9qbiQbr+zVdERxglWHVCu9zuu3YcKLtqjwPGvVuZ9Fhrb+NDz
	 KjyK9mqIiWBaqEqYxHiY/TvKeCh80lSE+rfEZUoNFej7oa/kEF2F6TUhSVgtmQ7VyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
	b=25b8JMB3h2hqY+TscIaVcedW8g1dgVGiU1B7QXUHFHdIy539QA5ILuQekHdrmnObIzgG
	 xYHQzy4He8RAWh16Pqrzv4M5i8ZhpHydL1RrfGUK9uWS7wqGhB1CinOISKLwKxvKsG5XL
	 Mwb6rCUQcDjokY8DxFeL3mTTaMflNnJgSD2VOrzLSTie+5y2lYrInazJZvoURuH9XlHs+
	 067mRGQyDepw7YAMmLMeqK3dO7T7mDaOPevkjTTb/FTY1Q+gVX5Nhl98RdfNbXfZd4ibZ
	 LG7MaNBGp0g8a2RJp1wQx6RRk1ZGhy1DfuFv71b9RNAAc4Mh6fNHHxfPmwi+SQvumLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJruQtNk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk77mk09;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F061E606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 13:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F061E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dJruQtNk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hk77mk09
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASWi53721500
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 13:06:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=; b=dJruQtNkNhcuU08N
	tFIQCEqIjrlUTTlMnbV4PMB1mBXKogBIfX9uD0hVHDlUJbQeQChgESBkMtRfZUjA
	Ea4b0PIl9UURQblDAKe+l9bHscneYqkGpLhXPGc4Ov2eWPU844ME41mm9mwcsdT+
	L8jpN9ZHwTT6/pvv2aG6Mlj0tTsmCpRAlNJPNrMwvpQehkyV6c+z+H89vqZ98qVn
	RiUb+2DHq7JpzTS19q8dw+Nz38faXC+gRzSRdTsY+Xr0T2+ulUn3ml9Y/sP3S8zh
	T4qgCbJ9l73d0CIQELjPE4S+AFQkzLPc9JCQ+rdYppGaRDQKyt+GkgztgJhgJUZU
	WLvZBg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23fq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 13:06:40 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db0636d859so35178137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821599; x=1797426399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
        b=Hk77mk09W9gMxyxnJFVXwwxYbKjsEqG5UosGjdeeft7/gX8D1uAFJhXwNEG0KCivQH
         p2tqb/lRVmDTq+hGLHtxH2CPDPgGiyFB8XMIyVmTQ2SEeyGuyy7RFg0qOIbGiYNXIIqA
         ptXJ4uOofl46XS6XfOPdZO5pBjGwUBWRr5AFnzEiN2LE2M33ERvQtmssMeda3VQQEB5v
         qfnRuHKDkD/n/BnOGkSdif+qpN3H3+f6s2RtpBzd471uiOmEc39Mn2iGVeSOSxV2Bi5g
         BzmZfhecCdiVr2f9ATOw0Xz1KJahXrNxk+e7bDjtueb4Tj6sNjOBtaOALG9GdgtVn/rR
         RI6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821599; x=1797426399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfGMsdSsyDvp0dbbm9jpEWPeDycceI5XCriheaJ3WnY=;
        b=0ccpcfiU3XypbvD1kzbInNyq2Jd6fCBu4Jb3ey9hiWq8SLwkaim02LHFtaGGFPy55P
         zEg31tXba0umlzN6EJXwcP/vdOVOcz1R3Mn8ON2BXubmuqP+ELv29fZ2nIdTap5oGHhB
         LN/9cSJWjZd/FTNarUkBHjPmWn/QgPejin/Ur/xN++88lzqGr2qsAHUmWsG4HFFsVrEj
         LDxY+hQW0a1BUgiAC46n2JoM1SSmu7gI8xMnjm4tpzFqWV/ipXqbPgCUFe6AG8GJezJi
         53shzX61uQ/kzwyhMi+LyQcA1TkzBCbNracvfvVKNbCSD/cF1EmbAgPvJXZuIkEfbI6h
         fIAA==
X-Forwarded-Encrypted: i=1; AL+hErFD7TCsYPvCYPzpDjPIuBQe+fGHGh6XWjO+fnguetXZOqnckh+Pe3WzyouMcv3BjRvJ2xRIj/3M3++ncH9g@vger.kernel.org
X-Gm-Message-State: AB4q+uGgWRttMSpglsc4vJW/nqrihOZptpb9J1tld1qNzQ+1BSSNjt2B
	cEzKlj1KtuRTIU9sCHDCGg5knVU1z58XsI2GwJbAvzkZZ6KZZhZRIlWQR/N2SDXKcc5kLC9lPyE
	kzVBpL4Yb/Dkb6beovBffCb3KJt1gSnY7Jbl5ednmCuleWZIH2D/gMCta5FJksW/kKcG0
X-Gm-Gg: AZFdTZdPoMtG+VUoKWo6FHbTbfa6UrtI6Sy1K9e5sA/DJjz7pCeHh9ZHilRORHZ8KB6
	R4PfcVBsVvPAM+vZOUwvz4kJO4oLM7ye8Q+i/VgatLjokwABKHJ7JL/XBzR/FxP/RLtqt4Wx/zt
	ALlijDHbOvhYqnur0mk6UDQPiu4Oo8BmC086+HVB0mOknfQZ9x5vG0GbDSJoUtR3wYo/eXcEhf+
	YkumLlU3n2gohU2QYhwJy+GDkHw0zcdbcuPJ6tHdHesc01qGoUlfdw0lgi+zmiAUJXDSWjVRog7
	xfF0Ix3k7JfgyBvmHofbcB52Sev5kPiChkf5HihRIsszvfmo3tf0o+SGCOV3+ZIOMLPH8Y+coBL
	9SzEHe1FEXB3qVt2EqH1naRzCirVIefBbMP72TNE5PvRyTOi2/OemWfH9SXurryU1oc2rzQ==
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr331691137.1.1796821599277;
        Wed, 09 Dec 2026 05:06:39 -0800 (PST)
X-Received: by 2002:a67:fc43:0:b0:7db:28d8:2f0e with SMTP id ada2fe7eead31-7db4ff28ab1mr331643137.1.1796821598756;
        Wed, 09 Dec 2026 05:06:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66660dc2sm684922a12.27.2026.12.09.05.06.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:06:38 -0800 (PST)
Message-ID: <8655df17-7b5a-4379-ab9e-9dc836a5c34f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:06:36 +0100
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
Subject: Re: [PATCH v2 1/2] spi: geni-qcom: Use dev_err_probe() for firmware
 load failures
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, stable@vger.kernel.org
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
 <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-1-191c705985e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 1Pe6o20vpHf-iFWK41eo6ivkI02RvwS-
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b195260 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=woKYwErzVfWzmjfpW04A:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 1Pe6o20vpHf-iFWK41eo6ivkI02RvwS-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX3nqC7Sh9RwtL
 4sr/I+AOT/5gYDvrRw+RrnG2nUyDPCNLCXLdcWFsyjFO2NMELSvDO7s4r7PW4fG9jVmqQZRE0BP
 +SaKHShrMWVlXH1y9AJkLqdcBmYPEQKdXWV+fOk5PQtmf2YtkeKthcLHVtl6dGyfb955suFfEdR
 EAAT2ZR/O76Wxsfux/i56z7HUi5XAJoy5MLAWJWx5UU4vDdy/gHgMX0euQ22w/g7HABqFqhyncy
 ctB3jqcyC7ihgqtZnhtYjS7ykHEZXoSVfjie6tHMj5nS4dJ173e1W5fv4lwzH99NmyCYi5V2ZMR
 FcrIOULsaHfTedf9SFRvfrCwuuWuJT/QXxyaDBLnyo+GnaU0OJfovcRdLxeCiDhcrNSwz+k4LMl
 15gRBgkO+PYzZls0KLb44lcSJdSh6z9Q7eKres02yjBdSXwHzOOdrGk4pnKP/EI5xNXMXELEoSV
 9V/pJjkeYiqgQOYfkig==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX8Av4KuwJnHcG
 be4IKnOUFtRDQJuw9XUEi/KF2wQ8BrMeWKIiTgLBTxB/5Rao3rnnzcTk8v78UK+dv6tJBM5t9sX
 xXf0Tf2aubZrMsCGPAAaZZhIsul3r2w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090049

On 12/9/26 11:31 AM, Viken Dadhaniya wrote:
> SPI probe defers while GENI firmware is unavailable. Each retry emits
> the normal-level "spi master firmware load failed" message.
> 
> Use dev_err_probe() for the error path. It records the deferred-probe
> reason while logging -EPROBE_DEFER only at debug level.
> 
> Fixes: 99cf351ee1c4 ("spi: geni-qcom: Load spi qup Firmware from linux side")
> Cc: stable@vger.kernel.org
> Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
