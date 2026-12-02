Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229504;
	b=JJfPEbP84f076QRE6GhwHsJuXvCk8M+FTuMpyzv4N+18NMeWwIjYpN8D6YNuYEX3wu+V
	 yccpplKzswnDiPAeXeI9Hsd2+DtZeF6vcaYgiHaN0srRUBYin4HSHNqmcxpOHD546tV92
	 hZwk1wFe0UP0XYgq78po+wd7nsgWPQa7OtwRUAj6vy/pLKqjj/BlQSkMtS5RXnT+/TN4I
	 eUYKbHf+lxEV5GL8YLvMnr7cPBs0MnVCTI1VrC6pe4T/Xdy3A9Jgap9C1MilVaPFADEhd
	 jUy7d2m9ExaK9inPR6Yj//F94hwQ49kRep7UlkQ2F+Lx9vZusMwPil2VH88qQhX33Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=;
	b=zMZl4Y+LBYe8DACn7uqIOUG/SKYCq8+SdVT5Ic9OTKFSASIyhaWIsfwLHmbLg3E8JUCU
	 A9QFt5lhvpHdR8FM+UtfcoeQ+X0wSWdflet/zQWqqPyUUPwD0fWKBh++LC6Jy3bdxVF5Y
	 acbcQK7W1Yojs7VD/QfvuxHtZhFtP7wUl46qyF1SWXTa4S+EX5dgjfxRmlFNKcBFmc+iE
	 mA+NVqwyAetjwvHXpOkrKta1ZGR2FLp7mTmkjt/JvCOa+XawjNzica7HIggnk0ArfRfrp
	 MuRcaVTKMgGAXl5IE5392CcBOBVf8R+7K/6uRh1yqfS30jTR+7TKntX+f+JpuC6ss7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO2fVuiE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEwEWDOG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C0A606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C0A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO2fVuiE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEwEWDOG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2GasAc713338
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 16:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=; b=hO2fVuiEYL+N1XzL
	50iXR/XI79Yg7bMtu7Mx49vKck1G2ClNnskn/Ntmugq0AABexsSaQ0zRla6OFUe6
	RRYawddsINWAeOP2tD7n5zYBZQkKswrpuk0WkpZAcCybCg++VReULxftDoTRdhid
	8FDh6HPI4XURSWBQlIm9exRfNWjx20034ihqRxlB92Tw+svm6H0+HkR+AlqHeSMb
	i8rNHpJ82Tka4Ysnanj0+2z4tkzkeZXlu0SaZRRwOEGHaY5f5lt4hxt3lOOTTIG6
	DyZ8Z5WMnkMX4A90ZFY20FMwjJRUQ2qOMYg/PtGbeAC+WvVwIWzoWzVQNjlG+WUM
	YWaXOw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a1b9y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 16:38:22 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so577483137.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796229501; x=1796834301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=;
        b=CEwEWDOGYEq2mo4vubDjluTD+pxBxUiB2sIxZ+RaYU5C0T+ahPllOwg9zknQQwpRcU
         NJ8IIxfLwn3fzr8ZPzRJQ1GZQq0OLCZbKecohuCalfjafCYXhk85ymompz8FzqeI5oXx
         mx9x6PycTMw1Sh5E8b6W5373vmidGOGiGUBXdfGepg8/HB1hQo5XavlPiZuHg4j7M7aW
         TjBzz6dFa6+xBVYLneuwqs/ij9rHWDc2jgNfx8LV51EZYEaHxhIBLzIIvmN8V1RzxxIm
         B/MA/4PtZXpvbtIWr/I7qT1L0bUvJCGvEaNC9ChbdZ+JvoH2s7ug0GgFkW/E3Pyr4aRH
         Z2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229501; x=1796834301;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g9VZXPa1MWWh00vGx4xRAeOqUg+L/ZHFMFai4ALvofA=;
        b=deYwtCD5G+w8w7+dXP5mv/ShY5xgfLbgClZDqwjTr7s8jDWQtmrrx1Xk+ZmpocSFkr
         mqR8d5cRpl2HMMlu7wU4wiSkpUq/+ImahwxB5XyCXVQhtmrTp7+AI44ok/HpXVJs1OHV
         IPMXBnLx/QCKBKt0MWrWt/mlFf8izKRp/vBivNnmI/j8FHzewDQN5o8FEPbxrxy+CeWC
         TAQ7Vmamfimr43IbBNNIw29fdBKAhsuNXda7X/6INUGE2P1Of5Kd9dgVmQKmPzoTWHP2
         AdrVFkYXxKTLdo6Vr+/UZU4cN8XuBJ82bsvsQmiRrHmy/MgfUVqgVW99NLSMOt6T+4T8
         RJzw==
X-Forwarded-Encrypted: i=1; AL+hErE6Ue4u8zK6k3VOUfutbTLn9mp+7jQx7EMhtcUqZLGVEnT6Vhit1QjErHc0h24+ol9v0OveIsaySdo+haQ+@vger.kernel.org
X-Gm-Message-State: APuU4Z/iYL+iVH0VtHXwwIB3JMHOTx1Kd28ZsGtdbpsy3oTzL7YgH8kw
	FxyJLQRlVJifUfy7o9U62WNJ/UZWFfYH9pg4AO70rVHS/x6NECfNHGDIM73IspX8If1B7qEhfrX
	AIXFb25UpaFe6zSwSM7GpMlA0pkXZsyGPxwgSuNoWeJwv5JPUnapOvZpAzFTH43F+SgHx
X-Gm-Gg: AZFdTZdq5vhV5CZGW0+JqTaNHJvoFEUFGn62sme5pmy1YuHAxzGffO1w5jrQ2XiQGks
	bn9Np0kUQtu1xngSZE8C4pWQAGGtqUtAkFDJ1dPtL1iJ9LyY+ehOK3T9cYXQ28sB0907wzXyvR/
	x4I+DiVjLm9JEtPwG3NpPBb6Dm6N90ySX8Ski0aruPyNfJ1Sspbk3rZfjlucleLfDpUs8iz72GF
	HylXK40IpNI+CsD+y7LRsbQQHjoKgHRslvYx97kV0soIrBw8UGGA/zGpvRLWAJb1w3fCMmZ4uqK
	lA7zxU8Bzs3yUTk2bOMK5kSzCvdg9PpH0uzuFpucGmF62n3/szljpyGUCV9PpWMNRR2GVCnGzkx
	QcTSn9PoZc81br9ubWzdeO2wfmWpjKgNOVPzz72ZsL5L3aZLvt3E9O6DgNSOxnMuqjMzZnQ==
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30651537e0c.1.1796229500933;
        Wed, 02 Dec 2026 08:38:20 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr30651118e0c.1.1796229496375;
        Wed, 02 Dec 2026 08:38:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aec3c60sm1331205966b.50.2026.12.02.08.38.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:38:15 -0800 (PST)
Message-ID: <c25e2263-4b8b-4673-9927-275c9f4f8eee@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:38:13 +0100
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
Subject: Re: [PATCH 1/2] clk: qcom: gcc-ipq6018: keep port 5 on uniphy1 at
 SGMII rates
To: =?UTF-8?Q?Andr=C3=A9_Valentin?= <avalentin@marcant.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Julius Bairaktaris <julius@bairaktaris.de>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261108072302.2311227-1-avalentin@marcant.net>
 <20261108072302.2311227-2-avalentin@marcant.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261108072302.2311227-2-avalentin@marcant.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: wyDBZva-w4Nq_lET8p-_ytANcThKF1u-
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b10497e cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=7bAZdoCWAAAA:8 a=E-mnYjgvC9Rf52G08oMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=7DsIbQzYVz3x35o7bboS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfXzI/bSiw11ON1
 z9s+eL9B8M2yBPuglZbPabub+Q2kaNKoJofW+q33nhNLcfPMs99zRW1qSA/Yp8ogR35arRvaTfV
 RdjfIzPwKaeH2GM/wYqxr/DZ2YInWsnPfvrrUb7S9KE2YNE3jRrPq0hp0rXfxo865mbfTalA2o2
 CEIFRrL7cwPOkLEAtIUuRDRXm4SVlZQPxaIe91LP3lxZGwA63wuZyvOSzwj7agYUZSaOf2ogBCA
 HHxd+jY2y1T/ZbfCRmKAH/01/Wmb3WVmnfraORBBBCJjIMMu/sY2dXJ88vkkWNrae1wM2j15O0f
 6CLbn4fKL5kIQIYcqG3JAkm16J+ZVfUq5mU+1Cnd6/7Nku7eZuY77ETfqAziumjGHZ9YEjCd9Su
 YXncOPAzR9GUA8HQedkZ3KF0JNPRU5MBWJ0R9RGjybh4hKQSB/Vwi3W7mTyKomgpXKX0k0dWmqn
 t7BDj8a5MGV6joYizmQ==
X-Proofpoint-GUID: wyDBZva-w4Nq_lET8p-_ytANcThKF1u-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NiBTYWx0ZWRfX72oqdI0VRzeg
 LVCtEgHiKJUuFSGD5h+cHcwdT0Q+l7d5AUQGpfeFr7TyhqIyUgi9bmgi865vtNr+vHWEY3241Z+
 5k/2eQ0/YmTU1VKJ38RowckpHQ6FNz4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020066

On 11/8/26 8:23 AM, André Valentin wrote:
> Port 5 can be clocked from uniphy1, which runs at 312.5 MHz with the
> PHY in 2500BASE-X and at 125 MHz in SGMII. The port 5 RX and TX
> frequency tables serve uniphy1 only at 312.5 MHz: 125 MHz lists
> uniphy1 / 2.5 and then uniphy0 / 1, 25 MHz lists uniphy1 / 12.5 and
> then uniphy0 / 5. __clk_rcg2_select_conf() takes the first config that
> gives the rate exactly, so once uniphy1 runs at 125 MHz, a 1G or 100M
> rate that reaches the RCG moves the port onto uniphy0 whenever uniphy0
> runs at 125 MHz, and otherwise leaves it on uniphy1 at 50 MHz (1G) or
> 10 MHz (100M).
> 
> Add uniphy1 / 1 to the 125 MHz configs and uniphy1 / 5 to the 25 MHz
> configs. They go after the existing uniphy1 entries, which serve uniphy1
> at 312.5 MHz, so that 2500BASE-X keeps its divider, and before uniphy0.
> 
> gcc-ipq8074 does the same for port 6, whose tables list uniphy2 / 1 and
> uniphy2 / 5.
> 
> Suggested-by: Julius Bairaktaris <julius@bairaktaris.de>
> Signed-off-by: André Valentin <avalentin@marcant.net>
> ---
>  drivers/clk/qcom/gcc-ipq6018.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq6018.c b/drivers/clk/qcom/gcc-ipq6018.c
> index 6943dc51153..a86b52e4276 100644
> --- a/drivers/clk/qcom/gcc-ipq6018.c
> +++ b/drivers/clk/qcom/gcc-ipq6018.c
> @@ -513,11 +513,13 @@ static struct clk_rcg2 apss_ahb_clk_src = {
>  
>  static const struct freq_conf ftbl_nss_port5_rx_clk_src_25[] = {
>  	C(P_UNIPHY1_RX, 12.5, 0, 0),
> +	C(P_UNIPHY1_RX, 5, 0, 0),
>  	C(P_UNIPHY0_RX, 5, 0, 0),

Won't this make the UNIPHY0_RX frequency unreachable? What provides
the uniphy clock?

Konrad
