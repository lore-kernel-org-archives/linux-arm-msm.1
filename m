Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027053;
	b=DbX7rC6J76QFI5Cv1MVIVvvC+waLAugI1lYxbmWmSVaVpV+inXL2xWO4nQzVg/unZyxS
	 /7wPE0ZBNFXuKu4Ne2UJbH0TRZiNMQgw6hRrZYYb+V92jtXSRcvqHzlmuj2+JdSmXP/wM
	 smnIraLtOBL0VuC7ce/XIbF7ub+fmtQp/roxiCeQvRTPuJHHi19KsOvB2UUKfrKmz/Fmg
	 Bm9lZUM5v8i9aHuRrBcAsUSazOZrf+bGSpGYKQVJFeCTsXufPaLIeTVueT1/l11RKHe/O
	 TeGYxbYnfjTwopazaNjZv1Uau41N8wW+p5nYBnYzv+1hrD+yhi2r/AExnoTO1Rhxfnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
	b=SQa3Tl7osRjl6uYA3tSLGYwIdaes5NFhyIbCbBYh/HRS0CwGEwBzgONTMTTcKfZMeTXb
	 zjtbqtiwJrzjspdLZXn1jHOF6m7vpIvGgmyMhzndbEqV0P3ipdIbBzJ1o+O6q5tfywwYE
	 kvfdCR9n3s+qM4QLaYNxpeRa9ycErbiMJQTtM+7z/oQk5NMhCUFAPzCGBt3C3zoStntjV
	 Ps93RMYtQtoXeGiDqMRT77heT0tsxUf25Ez97He81c87GFZPmmKIeL/4Cb2smeqmIQaPz
	 jOe7J+O5z7Qp6W5V6Jq9MMibxX7yUeqAZ5WvrcmHoOuevsW2iXiVVcNEEe+sIU69tcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p6oRjKLJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HYb6+jVa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E71606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 22:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E71606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p6oRjKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HYb6+jVa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBK7iVd1598635
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 22:10:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=; b=p6oRjKLJNEhvfmVr
	8W/Cdm/H+9Ed1Tj3rj0D2THU/Ra0Qcy9+HiXZRBPVWO/XWkVwiYvPUdd6qnCh/H0
	sGBQ8uOXwxHuCampyAENIOND68/r/ao9iugZvDA7Ic2HssqpFt/jod+RnBmVkQqI
	aID5dvTbT8CPGnTF0XAtekcRg+aRnv9IUiwj6w/qHcXN0ESb2OnrF6RVDN7/YgxM
	a9hQ2GSszB+qwu0JUR136K6Fn36/TqkQxdVA4RwZxL34tchQ5tuON52UXL4Su1sj
	Yt2bA87ldrTIr6F+62NR9zc3XgzQguueedjC3VlZqBaJFRC7blLzTqoaCRFcwqzi
	6GXMow==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt93jan-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 22:10:51 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so353367241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797027051; x=1797631851; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
        b=HYb6+jVaoRvb473aXw7Nw8PPzFB9Wu4qItwVgDsaYelxgR5V5yzNss5WAz79bBZM7/
         1SIGJf9NbuCgGWsZyddTezIDCBMzE/I/i6YXwlni7U0G2T9JwodaDY5dTU9mAgYSecuK
         OJPYCOWnZoB75Xs/aHGuXakezdWkcu3eVMNILFmXkBQSEntrJJRuRMxueGRZn0KnEH2k
         +5X7dCo27ZDr16RqXQiOdbpPqE4UmNwBwOpYL3iADPXIDZMhgDKlyewzkCahejIS9rhN
         uaBwa+sLNSc/dgRNEh5x8aJuIn8UTo0MUC8djQargxFZ6PWLWpYQEOrwqq2Z2vixRbt9
         hiZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027051; x=1797631851;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
        b=RHtUFujdcYst8RCkOYbleq9wL3TO28/NP6IkptDs1xhS+9Hpkv9DKtidNvwvZBBgLn
         7Ud2e7qxTUQifVxjk1b42DOx8z6T6ed08a0o8Z2kDg1Pl3VcRtN5SM/9w5QmwZ8Xg9z9
         bNCN0Xb+TT/Qc+8ecX2oJ/wmw+a3AXPD8DbA66DdeFg0H+rO3jE2OF9Cu/mwPIjHUKzQ
         L324nFvbggPO2MleBvI+0PFnbuMZJNx3BkZRQBm1PTOgTFD/2pg9OpAtowzB1V7dLto6
         15+s7tZRub8zJq3MirUIcyRjM58fYIxZv1OwoPyNxLTLz4UTfdELfqv9zKa3LkcR1snq
         dMjg==
X-Forwarded-Encrypted: i=1; AL+hErGPzR2bTQAeN1fw0kY11Yam8gylC3ih53c/b7b5d9LJoDjsQkuZ44Ga6C3HpuINosbwWh3eBzGBTiWLIOTk@vger.kernel.org
X-Gm-Message-State: AB4q+uGE/D/wTmuYJ5Tq1o7t3EVg46xugzyeke1WaICDnqvvQZ/6qIhC
	jclYpUJyKo1ZrO2nxyOMIRVBNlgpIBuLVzCsRuqz7bwv95gERGaxQzTKnTWmsyj11V49gu4z6Wv
	UNBVkvRVKLkzFLKm9f6Phe7KnZbBC5UL3w5CKKUThB7ufpFEnFBuaxpQ3LdA7Q6SNON0EsXi1mg
	latRI=
X-Gm-Gg: AZFdTZdVik2DjqrE9HrB7VzoODVOLoElHlKiC4pSKStOTes1mDmzT/p3KteiW9/1yZ0
	PevGCQ/9oPFn/if0GBlsQJvCmIku6EZTWB7pHUqlkiceE89tkf8qNSJHctMl89a8HSn/UW6ZebE
	r6Ynt17aFyI3iAlc57jK727pHUdr1SoKN5z9bHemEUs3/X2izEEslqtIV3w2lw70sy/o01Do5zt
	VUiNdMDikxP4rHY0bF1fpXHP7lP0LaUZ19E1ePoVvAob1Q6frj09YaVAMX9ieJwgCohBOQ7Sjw7
	P5SeGTssS+XoHcwEGizBm55aFn8KrabIEN2LZQdEu0OxNXaOHA7dRGqPzzhjMnMSPJlk+6Yz/NK
	UTJq+UmW1K9yd3xoEFm5P2lrnvPRtOwR8v26vbyZMczaJ4AIJIv56mdT/BuTgsBF7mh5VEmHNS6
	xislBvSfVyxcuj38EN8+JIGAQQ3f1fsJFH5uXwWJqd5lQtjVA68m2q7qRoq9jBZ46rkVEbP35ga
	lLTlhM=
X-Received: by 2002:a05:6102:3590:b0:7db:153e:1a13 with SMTP id ada2fe7eead31-7db729fe4e1mr3172010137.0.1797027051076;
        Fri, 11 Dec 2026 14:10:51 -0800 (PST)
X-Received: by 2002:a05:6102:3590:b0:7db:153e:1a13 with SMTP id ada2fe7eead31-7db729fe4e1mr3171998137.0.1797027050659;
        Fri, 11 Dec 2026 14:10:50 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34225184dsm6744257f8f.31.2026.12.11.14.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:10:49 -0800 (PST)
Date: Fri, 11 Dec 2026 23:10:46 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Andrey Derkach <gabin278@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Message-ID: <axx05vTcQqrsomAa@tern>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX9NTP8ALdvBPu
 tWH5NIZm3XjUDZ8Rzx7U56Qoq3TFPmVSfTqLoA94gMEv7m/+Sa5wIg8MJ5HQoHCo55Wq6cReZBP
 UBe3jhZiPnrX+3j6eR+2X48ss24B3KU=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c74eb cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IMhub2P-MAQHQC_nrvoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: eFpTZvnMu4T9lUfgBvHLOxDCrfnlbXio
X-Proofpoint-ORIG-GUID: eFpTZvnMu4T9lUfgBvHLOxDCrfnlbXio
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfX27aU9cEC6DGh
 9Et7etuIJVIE4rHrO8ZLGr6QRjxK4NnbJ5DIY/8cNyW5tuHlAzSI7gtR4w/dBcynPj8Rlh19Guz
 kZ03ZnVaDlsYisKF9VEbatVYYbJkS6TArM0i8Y1ilyCzMUn/frXiCZut9kauAocWVlfcEppmP7b
 UyfmCMrtEmwrAlRX1IzGAtvcGHyCC/IbFik/lvjh+gVNSUzUUFIAGesLFr1DhB+l41UotHcseL8
 GixJDvMwMjDBytSfB6sCi4WA4dmomQzm30xfu/jI3pO1tS8yt32GJsr+iJEbKqpCSv5JV09Fler
 McUrMsxXruNJK6qCC9rpHR05DqQQMAJwoWr8BHWZrmtD+MoG3dvL8STjF33Mmywec4JlBGBNnZ/
 OGeHH+DxSUrikwsbMASzcWEEM5E9dpOUNag7jUdYEVYsH8Hudj2M3HTtmqwiAqb1sLtIYqdFdSI
 xlWZXnpC8jt5V+F01nA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110088

Hi Shawn,

On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away.

I tested this on the Glymur CRD, with adsprpcd and adsprpcd_audiopd
attached, 10 ADSP crash recoveries (remoteproc debugfs "crash") per
boot. A boot passes if there is no oops or SoC reset and the ADSP is
running at the end.

On v7.4-rc6, ADSP recovery resets the SoC (PSHOLD), after a NoC error
in some runs, and this patch fixes it:

  v7.4-rc6 + 7b982a5e39b1 ("ASoC: codecs: lpass-va-macro: manage
  clocks in runtime PM", for an unrelated audio reset):
                                              3/5 pass, 2 SoC resets
  + 81b3908cf7b9, 112dc91edd51 and this patch: 8/8 pass

For v7.4 and stable, this patch needs those two linux-next commits
("misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver"). With them it applies to v7.4-rc6 with only
the context of the fastrpc_rpmsg_remove() hunk adjusted.

On current mainline and on linux-next, which have 5cb8f2410bee ("misc:
fastrpc: drop the DSP-response reference on channel removal"), this
patch fixes the page allocator oops Andrey described, but the ADSP
then fails to restart after a NoC error in most runs. I reported that
in the 5cb8f2410bee thread [1]. Without that put, this patch passes
everywhere:

  mainline 03b7d7c0643b + 7b982a5e39b1, 81b3908cf7b9, 112dc91edd51:
    + this patch:                             1/3 pass, ADSP offline
    + this patch, no put on channel removal:  8/8 pass

  next-20261210:
    as is:                                    0/3, page allocator oops
    + this patch:                             4/8 pass, ADSP offline
    + this patch, no put on channel removal:  6/6 pass

The patch doesn't apply to linux-next as posted: there,
fastrpc_rpmsg_probe() creates the CB devices before registering the
misc devices (create failure goes to err_free_data), and the
err_depopulate path still calls of_platform_depopulate(rdev). I ported
it by dropping the err_invalidate_sessions label and calling
fastrpc_cb_sessions_invalidate() instead of of_platform_depopulate()
there, and in fastrpc_rpmsg_remove(). I can send that diff if it
helps for v2.

Adding "misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf
ops" on top didn't change the outcome on linux-next (7/8 boots with
the ADSP offline), so I don't have a result for that one either way.

For v2:

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210

[1] https://lore.kernel.org/all/20261127104354.8452-5-srini@kernel.org/

Thanks,
- Loïc
