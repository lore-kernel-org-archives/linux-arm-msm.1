Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209896;
	b=Rg24SRI8gVY7ScAu0l/EuzdIErfuAGjmzNzqp5DBNXqUS1c2/Rsv87du5ATNn2o5I3wg
	 xGIVM818Emh8c/27p1tw6YYQR5uoYjGHBxFexS1YM9qML9eRn/o0Rnr34U27Xf5ScSIfy
	 Hd5pMV5XRLhXRonfr/OV2W16nKJt9cdyJk0xcj0ahkrxEtYym9lYjkQq2FFnyjq7VHuJ9
	 KDl3YafZsM3ofZri73xsRtkv5/I3Wfjh96+S5yQB5YrmhUE8LWaM1Bag5m00EMZEvUI31
	 Ub3Ooyf93OcCONCmH7LmJNNvA7kaZGeBPDxFes0tknUTQdoyyHvMByHG4nPys8+17QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
	b=rOZUTm3SbZ83uDki9NQW3joo9AZC6sDYmJk5N3D5jlEb4CjrusL35jbb0p33p4ETt28V
	 f6fwTYoZ7p3NgLwgO8BlHpx7xCovgGbal+TjBohF4bTrECQBSsIUSeLdK/oh86L/U3HBo
	 VdSsyIuTzMFclt5UsjkKboAHmqYDH/pj/DDd5JS//SJ6kPGSyX4opY70O92Su7FUSYYm4
	 tm/CeqITB+1EeDaq1vthBJeh/tJOY5jr6GtNOgvtwuX/BuFKLceF26gf1ZOAjGG3hEcTV
	 RTnGOTlWc2Yog7sF+b17lf0Gpf5gy3yRQIoQcXs/MxrsgxeWegAWhWyvfWkY+so8BtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRjBktWs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e26lHr36;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D112E606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D112E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HRjBktWs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e26lHr36
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9cw018885
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:11:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=; b=HRjBktWsvpsfG0YC
	uOVeDIhAcH8gTP4S+2Ia01k2S39/MjMX6Jhlki3n/jumE7VyFePx6/7U3wWCisGN
	74pR1foroUwdOeHX+NrM6LPFsswzFObXPDKodpx4uN0L/Q0Uj9UqZT0kojE/KpNW
	8wF6N6taOQvZw/X0qV9oZXbhIOEEBeMggcUuWtd1jj4v+tGDin+yqhn8M6Z0Qqgb
	bV7wZ3czO0S+roAr6qEiLYru7y6nMV7DFWwKoxFXD8qVoqKOz185ygLE+E96sb4c
	9OUoKaV7ql8nIttgbhonvmruj2H9601SbI3OlYHrrPED8b5eoeGk7Rosm5kOkqeA
	V5ZZeQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b7w9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:11:34 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so37691391cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:11:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209894; x=1796814694; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
        b=e26lHr36Rr2rG63VhNUjXc1Zd7ChBNx0F2KYoQ7sIclPUX6Kv94II8OgP0mEoYWODo
         7+ormYnIXp4XYLSpfaMmYNIMpnsWEC49YSfuh+L35e4XTZpXlpcfuZkplJ/9qGcovKUI
         f4q4422ZgfyfpOj5Bf5ZWIbn2nItTQaCZt93W9SRc/A8usicZqxV9vB/kCD9jWke1DLl
         uo8aao1J4YgboMGGaahWD1mvMwRA/fiM3w9krmv/QNS9shhE/OsXwO+AbmeUZY/TeWbZ
         elTXKkfSHKlzGOrTFjbVH70X6NZi4nHmfwRdKUCrQ5ef590c9s7XdIF9j2PNFaixK6iu
         RpZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209894; x=1796814694;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lhTmZz/UH2ud3Bqh+Yi31vE69bpeVF/vEFxWzINKm7k=;
        b=Qr4zZR+eiMDS08sWkMqShInoH/o0efDdyz5vFtx04FOJZ0UfCK39GwpW9I0DfsD4+g
         W3sk8jmItLxAwe7b5pDP+zl9BXzfXw4+EJseqK21kpL/3+v+tRW5/IjzMQvQSwaFFHkD
         ftipuIgHuPRcX43aZxywDpbDf4pvdP0gWIz333se+MqLdzRFzTCLInmKUA+pNbOXP4kU
         mOytxIa3mhMHQ+bv6XtRPh58ZPYSgroecQ/WM1WV2wUAXAgigC5eo8oFXqS1QR3R4oGL
         gEkw7VpG5VDYrTQoVBFJKoj5flnuFGP2cd0ftJoragKr+m1R2FQXon+mHkDAfqX24vJU
         G83Q==
X-Gm-Message-State: APuU4Z8dZUwlV0Y1JE3rOBUh+HusW29UDWxIOOb1nwnYWK9fY6ATLjQ9
	MHyLNqWbMQSwy1vpLJPxW8AGy2LLeUqYnN6YlNj6541NKXJsAfrUw78instvVgwtfrqAspoycFU
	ZIH2e/wbjpXmf1WeMza8K5s3jWtM6k6pyr+S1pf1DRPYlqjMKadgwNFfgJXHF4dSSl49I
X-Gm-Gg: AZFdTZeTxQnyyxM0wLFfBuMxjcZEhiM+ODuoIz5217MzVU4ujPiXphkp21AJfm+s5HZ
	Dldyu0JhDFtX4p82g0CTMdkxEKBHNMxG55pinPzNLdwCuTIezxWV6Uy5lA97ye/jyGKEW76SKH3
	UXTxyNeXiFDFw8PCYXqGGSzqaoN8iVY9LjG2LvpoakOb206om8M7b6w4hA1cJQJHmpz5Wfplct5
	kcgqLhVH3lMl3rmFEkLckyJ6dObwqYvzMKzDF3jsCT6SQ9xBymvRxzuwvLBPUSBHYsV/Xr+A0/7
	WBO9vd0JXJi1SiXRVani5oaYbshq6em5Gr1j0zOBUx30mhSx1fNVu9L1luL1nG3ew/7u68zE3pE
	d+I1im5vOTOCzTsneMztcOX3Kupt6JwiMRuqmn4J1oz1b3HTJndQlu+7mXsH/1dDYHlW1cw==
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr466333041cf.1.1796209894198;
        Wed, 02 Dec 2026 03:11:34 -0800 (PST)
X-Received: by 2002:ac8:409a:0:b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55dbbaaff03mr466332311cf.1.1796209893526;
        Wed, 02 Dec 2026 03:11:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b030ed9sm1353930366b.86.2026.12.02.03.11.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:11:32 -0800 (PST)
Message-ID: <a559fcb8-481c-40e9-aad1-c99034a88a5b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:11:30 +0100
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
Subject: Re: [PATCH v1] Bluetooth: hci_qca: Wait for baudrate change event on
 WCN6750/6855/7850/QCC2072
To: Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann
 <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, chejiang@qti.qualcomm.com,
        quic_chezhou@quicinc.com, wei.deng@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>
References: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202110933.2986272-1-shuai.zhang@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX2byRG9iGM1vh
 8H/G/f2gz17I181fANHjYnPpaO546qVB/MEeGY0OMXAQqhbz8GLb01T690a1jnM5fM89agXJLYg
 GOwNYmzHsO002SiT1Q8oFKxklzwgVIJrNkfohUU98lrN/2hJKAdwaSr8TPlhdoYITBh6IlCx70L
 0EipNm9zfUGefYTwDQkI/qyyZfL43K/qiSTH9H0MeGBd62qBpe9Gsj+VQr7giLCVQqX2ezdXEZd
 oz4ywqvoseTna7nONvjYogurFCmNrJU50H1YT5BkmfsMNmCGDzkoFpx6EqloRcDxDBJdtiQ0wlJ
 JDp9zvuMafmWp9Av4yWbIEsGH15eketJ5Durv/zRBZ5bQUlvzmPuqv4qDRUhTXggpByeNB7qc+W
 gga6NAm2xWx372/ry0u2MU8bTKPPdANNgRh+hdKKXjXo/QPAQtrXkUl9enN+L6WfGQV7se5kIqX
 eIOPTuTrjUIQ0U/Xzjg==
X-Proofpoint-GUID: _48YulwVe-Ki58cbx9kdhCDzojngoqfK
X-Proofpoint-ORIG-GUID: _48YulwVe-Ki58cbx9kdhCDzojngoqfK
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0ffce6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=kCpr30iF9jLdavwIBpMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NCBTYWx0ZWRfX0F4rh+WG3Uiz
 hmSuBZLVjB98gak1xhfpmuURJS5+BgerdJu1eq41G3LiFnzajPiM8sOlhgqKYIrGDRc/rtPlsCA
 9jwttI42qlFFXrkHWj7cj+nHtF60Gdk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020044

On 12/2/26 12:09 PM, Shuai Zhang wrote:
> The baudrate change command (0xfc48) is written straight to the UART, so
> the HCI core does not track it. WCN6750, WCN6855, WCN7850 and QCC2072
> answer it with a Command Complete event. The event arrives while the
> first firmware download command is pending and ends up as:
> 
>   Bluetooth: hci0: unexpected event for opcode 0xfc48
> 
> Handle these SoCs like WCN3988/WCN3990: drop the event in
> qca_recv_event() and wait for it in qca_set_speed().
> 
> Getting the event also confirms that the controller really switched to
> the new baudrate. Without the wait, a mismatch between host and
> controller only shows up later as a firmware download timeout.
> 
> Signed-off-by: Cheng Jiang <cheng.jiang@oss.qualcomm.com>
> Signed-off-by: Shuai Zhang <shuai.zhang@oss.qualcomm.com>

The tags are suspicious - is Cheng the owner? Or is a
co-developed-by missing?

Konrad

