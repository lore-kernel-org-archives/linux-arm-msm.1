Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241761;
	b=f9hMeN1v3QQ/55x9H9gmaSLcJrsm8SesACizFOyd0fyjswVvXjLASCtfMWQujMqc0zsu
	 cw/srcnhPoEHDYOCFnJGgUZw3FRDCPhmAskWSXmSjqNaQWbHRZQR7JOsM6/ljcnhJipuA
	 8+/3StH1SeRJ1w/DmLnCYpUwuBvq7V6ASNkd6mNu9q6jyS1SJOIuUDgDVu8h9ncUATgDX
	 qKxF4olf6W6R7hM/yo1OxnfIfpCI9m5N3GRuW3WFGTkKFLuFF3TKJZJkHQmMGFBhQqyiy
	 wrF9SPLYPiQTzLzAoafPhbr4z6Oz0DqYDOe20rpUF/ML12kbkBCb0auWc6bdZ1O32qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241761;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
	b=iNRZQEXLyLYyfJY+A636BWmoMU+cVG79BY1bFS8Qhsi8kErrt7RhZxNxDbc/5zBwMcn0
	 AI2j+7LYQPJlzc6bjqBZtwV8YNVELequGuC3INh9UTS1PBfUNcUstdp+2RjhlkBm6z7QZ
	 jMM2z3+WbQpmKd2gg3J7eRqAnHVTfSpTVn7NINnSNio/i+ISJSvkN0FtgXwvTQkVRn4S2
	 ZzfMiWS6CLUwiR46SBbSRYY9mmaQyJMwyF2OGD4FfR4BiapTU7VazNFAt1d7NuZz5J09e
	 apPYaYYfmdvyIIpk59WVULH9EOj8S1XCz01s97dZ8ErAKjLehtZHfPbWlZ9oF+LkgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ku/m8Ldy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5513B606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5513B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ku/m8Ldy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oKb13892690
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=; b=dFtDydtuXdrNthNO
	3ny9W6Hm4uZ9JdP7yjlr5/pc2ZUBnrwXZknUCu5GH7xA2g4C7f9zbx+EJVNaGTYV
	fKKwJU+FjpvtuAORZMuo20S6ZXPUkgLlZPaUhWxtavM3lQZKENHQrPKHVG+7tqgV
	ySNRYSsSNP94UO0kpS5f8oQK0JDNW/fEwjPuNLOPowk+z/3eu1uruS+7igpmZ0nl
	PxqNBb+518mnleoRzsxkezHyCXDaES69P0MDCyCkVDLRUXec7mbRqn0xFDvjwKiA
	DgR91aHUJna9jeKHiuyJ0qArt57exi3iUVJSPl1GAKTd71vDk9lHYz6NwOYPh+yK
	2nX3Sg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g83b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:49:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5360b8cf8f5so8536821cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241760; x=1797846560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=Ku/m8Ldyn7Z/vyGq+eUv5kXYOfBQLzGPiMLJJLoWyDLQa7xZnnuzeOrJm86R3hqhkg
         7A3+ggJVIOnCUHaCAVRxHu4pefzJOTrbsm88xl/Lcdz+iPj/46LciE6EsfecWH7f1PWz
         WRu9rTM7fFgwaVdmzFlp2V2CO7gJTJagvTIcyWC3Yqf/Lg4pMmP3NavPGhdfXJC0/Ui2
         pCf4Y9yOr2uuBzRqJDVUa5aPGsboMlqOGFzBCbO2wxfejGVECtgqnOLbwYrAmGdmp9MC
         8PlGVEL/rjSNM76rgCeE8tlSm4+70mMF1EY1FmQ+b4tggME35GDlIZEXODDXlxftklyw
         rGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241760; x=1797846560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=QxkAsIqOKQfmmo+3JdosnkDjwgk+0Y104y237W76eULvias1PGlHyRu2m/HeEcF8jm
         tgaOskPrHZNsPhazfBqwo9Zc0BSIdJPOFq/GwQFumv/lHWGaP7biiqxW/N5cJVq1mMgr
         uTtYTBlZxUlkYkf2hIkJfpz++G1WImbi56+yPpgs+Jot5VPJ8cZh9JUicy8EqGV80O/J
         MPmHomwjFkkT0/xGCY+sa4HB6PLAj+WeXdDPeM6fzDshW1lldmB+UUa4rYo7rcOQbtgW
         mS7mP24ehl56Kc49k4hbqUtfqaYGczEfal45N+sUl+4dQuXP1FQ6zFDexdbM+SWGiu63
         BP7w==
X-Gm-Message-State: APuU4Z/CC5tuPeW+uW+Y7V2AKugo1oY3ujrV4u3u5KuEHQ4d8fxQjugr
	ICGlyCeHl0RauD1DWKozdfw1Rnt4WHB2NXeaeHzh1SQPwD37Kq/rzucYBI4rxjgPpvzQIgEU0Kx
	jkT5MVDrtTQe8q5x/5e4kaYGchjV57wAQw48+KRWMp4hfS/+zZw6BZr/9iYtkltVQ2vXu
X-Gm-Gg: AZFdTZd1tut9Wk9Nj7fkPDASndJLZfQm+ilu3ZmipAcerJFhGPa8I6int8cZZfft3Q8
	WeQDrv+x11cUZjgYsJbNQkiBnGu7fOyxD5RyuN16oTSJBLH1Ab5nD3DUuCAfQ1F7OolDqDgsFXS
	/qnO2ymQBFyz0EFr68Qnco/kKHoFPv+UziK6rkW8MdJgMmGDmkm04jRsKpQLh5eTSKW8fUNbodx
	Iv2VfkblXQMduJ8PUyd7DqZykdWrE0JS1i/6vTD7A/Ok5f39Q83RN9hNkVzapfNbuMU9iwaMaDx
	jwCm16KUmP4sNZPWpR5K8/uPMFwlVCJrYEOrr+LN9yUMWarrBBg16eK01ytVNr0exOdyzFivYnn
	ojnynVrMhttvVAcun5OOrarBqCKcq5QZxpfYEhaUm/ZCYT9I0AgxecBrb3fXhjfMYYzryep4=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200731cf.2.1797241759549;
        Mon, 14 Dec 2026 01:49:19 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200371cf.2.1797241758992;
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm155746966b.50.2026.12.14.01.49.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Message-ID: <c677c545-663a-4d57-a353-e0bd7b7d4f90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:49:15 +0100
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
Subject: Re: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbba0 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RGYMJifS2nHHJXhC3rMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: rUD8EV4BL7HZmSa0D8f5Dsh-Q7rnS2-L
X-Proofpoint-GUID: rUD8EV4BL7HZmSa0D8f5Dsh-Q7rnS2-L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX6FkGZm4aO2ID
 9fyUSrB5tueKwe50nSiO5ngtAVTdH/ah0Z6GcVibJg4fIys54SXSSocQs8axFF8vh4lok1RBqvT
 /9JV1GJ6slNwuOnTHXWdzj8qqWiciw27zcQ4IxZUQSl+yZaIYSwyESDZz7u15BE4qnuB+Dmfa2/
 sEtKpgq4/wSRI8MjsQ73DWlCZkSB8ieo4aTCixH6BlIt7cME2p35gJEF0aqORkHgHDh2djUrljE
 rNeVP1GpY6DRuN+pynEhNlRLKrYNFlYAiZoEJZPkwr5l6u61eGNvmaimIrWhYfi2vPkKVk0hidC
 1Ma5xS1d703slUyFFghOPIy74bDXzjoHasnSABTrWJRTjzpgK68jtV7cyI2Va9h8aczFD0LozK+
 NQaWy89+J/ZB43bSFCguREMnWAPOxiNIj3/YGE3sdmMLAXSsZiZZM6TR4jvjhcTfkCLIfkUnwsp
 PqBhiqG6+iGsAXGlYHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX7Dsr1BjR+EXZ
 AzFoQuyHmkbhQmxT3P8Hw4sJ9uSyG6HkWpIXbC3hx8GpljfY6yCWTZ4giIFXaT4K14i49DAr9Jy
 afbPV1aXnzIHkfTQ/FefVzxMh7RTK4Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
> 
>   Bluetooth: hci0: command 0xfc00 tx timeout
>   Bluetooth: hci0: Reading QCA version information failed (-110)
> 
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
> 
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
> 
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
> 
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
> 
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
