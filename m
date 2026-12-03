Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298314;
	b=kyQ+B7myuhAIYxwa5YOo2RgUCd6wVf3LmJQSE5fv6LMA357F8+15poIEKq6IQUrspddM
	 tz+S74p3Sh7t2mN/NDcc8hDQLnvK20C0Dw+i3cp0AMbzL4ltgbhUKzMhE8EezH+di85q7
	 dK6VCRsaOJjhNs+zsHTrQYi48JN3yiOrij9RYUVNvonsN37eYaounNlZB2dJ6DYDjc90J
	 hFCfVDPt2TSg/Khjrzkm0lwt91feTe1Ukg36kCsoBnDWXf3Ol4MVgpAxUekcRDQ3HW2P4
	 0XySWoQGpP1r+u9aqBEhrADiAEoUu0rgnfbjNOLdKl2q2+Fp2Tidu8/RxmeZEpserQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=;
	b=UkNCmYZ5MwKCGjcNTD4pwJC5gqhru2ScOusYCBRNRSVEuzjwjZLTAg0y+OfsI0jASSQ4
	 FC0N/E8xwtQNw5lvlDewRml0Uor01IIKIubitQ2LPoXxy/uw2SjPHialJM+RNhcAEPfHN
	 O6x0lxfUOW+5TeQCWcWTkx/PlHSKhCM0yS0WvxrUlNLuNVupgamuXYh+htjgakkKGk8fV
	 Hslg6Imx9VN1N8yxGKUOhyo92acWBa4EeZZtdxym7JQs0VtE7vvAP8yPfgJLW3jjtGmfk
	 Pvao/YePfbXgP+Dc11Yx7AbmJM4dNSpfsSiOX04Br0awzvnhitYHhr6RYEpCVEBLvHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3mBPhQE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjccxfGk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DD8606A337
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 11:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DD8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c3mBPhQE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DjccxfGk
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGd4U3324124
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 11:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=; b=c3mBPhQEywYzvsu8
	7QCP6iOoERRj3fEBSzYwSEi8O0AVgpztqbf02SL8H2H+n0KtMHiqPukjULnNgFJy
	0zlHk+f8+kLFO2V9F0kn1mxLnym75XiQb9xOHiZdKtm7bA4umUYamxAUD2iL2JiU
	cni+wbnolf/SF8/Wayg3i9lTL6tjgRMYPKqesbk6XnCl2O9ZO+KF4/4sh//HepJD
	UakHiMPJJwX5oHV5aoelb4k7l33QswGsxKQM1mWcY2vCWz7WZKW7XSf9ncPA0WpX
	rk1WWcp2MG/h3BicqK5bh5ftm8IEjeg49BlsKO85JY9Z/W6Uw70OYiNIugItuz8z
	AIrmBw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y79p1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:45:12 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c41fc3cso37127321cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 03:45:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796298312; x=1796903112; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=;
        b=DjccxfGkzYfPKw3HrEaExFm3CJ/Vl0B1R4iqVIyjOyoSsLoESQUm6agD7kk1D7bUXz
         DSn6/0sVwa8wbwiyUETZANI1J/6YFqG86u39k2IGe3SmrUvA3ZydqaV2ozmaxl8OpbMX
         1fMvlL+dyOegN0J9qEsaFRGbUfpE2NcZ1gxCwInmEhDhGcRYa3pIPGp+i3Hh6KitQYg9
         3P0ZXTXVn5VXyqx59WhH2p2eOJOGnWCF973ywFCo4pfPLcrDom5TGMA5ocnrNiOA1i9t
         CkkDXkXL5x444pBeaK37EZFkH2Fk2SU0ZbiQa8fvvLoSzCxSWU5t6IaUNTTucWOicmhZ
         uNjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298312; x=1796903112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqzQxoaQdL28cySxNLkOAF2Rwvt8u+hEPyYvUmMnkBA=;
        b=OslLlZ6G8QU/yxvXqsJ1gvYdv4YDzY5HtTgAQtdecHBBwA0801XMylkxDsjyJoMZm4
         OXLsQsUpH6aU9kNIQtW2pb1iTHd9dh8BWEq6e4+n79nPvFn8hip1kks2/b9g/Zwrh3DZ
         6FNJDi3JnhZH3D9QcyWMeXWI0NzdAZ4mK60PU1Uj2zoACAuxLR8xhGYhxrQ12yVt3OKK
         BkXQfU1Xyz8DXsf+UYd2xETWt2kp3LL5B0Ylu5t20LWYyaKg4FgpiIUIo1QyJAHs+A98
         s1fjUHIHoQPbyzSZ8JbgJK9Jx9y7Sh4jiwJGUh02RTLunz0OqhaRhyHV+FTXZ8WeKmIY
         jv1Q==
X-Gm-Message-State: APuU4Z+Y9h5ioOdQO0V2EnnNU3N0My2gfWB6rcoGHa0+6GxfCE1htD4t
	nUg4KyZuy0k0x2ipp66qnRcdRvnMw2SJGZ0SWVoDiOVlsoAVra9V6MPrOAjXamBZZPOy6BA+rXL
	oLZyrUmc0QVxMxhANl7M6EHRtBbddCIeNP9r7e1EgpSj2sX09+M5ghb3DiQ3qVoWC9Ckh9hW4HA
	Fu
X-Gm-Gg: AZFdTZeN26GoRDfTeSLe8bR7wM/xYUKcdK6v3kEWV9vz2cRRs2Exk54uVYtl0i5q3gA
	NMjs0bwfAfq16T88xiOvTg2qbKuhRLIivjhi7JtcSm3Gbgikh4mgPhapDhpW/bLgl+qFrZnDMZi
	52ALDH1ODwOCaofCEe3fA3iCtJFPxlQa/1Y9Dtpq1DTpGyM1vGunsAPgZAp9e59So5rrqIOewy3
	9cWpzHoTyzypOKRR9ZXtj2SIGsbX6+IDGDxOA0VZub7xacUBEP9IFhnq5HgbaRFigUMkcv3d4tG
	IdgSIc1Cm3HBDJPpXW8/BraG1N2kgmkDlwWVSO9Ahm5kGlJPRcCQ96DGJGP3iRXtxRVUVZahHPn
	5YEMaocUvcEj98rliZrAl/KIjeHd7WcyFdY4GCsx898HtUotyGg/xaJzzYWteg35TZEHqGA==
X-Received: by 2002:ac8:544a:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e2a65e2d6mr20387041cf.0.1796298312085;
        Thu, 03 Dec 2026 03:45:12 -0800 (PST)
X-Received: by 2002:ac8:544a:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e2a65e2d6mr20386631cf.0.1796298311500;
        Thu, 03 Dec 2026 03:45:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9dc7asm1467571466b.41.2026.12.03.03.45.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:45:10 -0800 (PST)
Message-ID: <b9d1a0e8-17db-4ee1-828f-4f87c5849d94@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:45:09 +0100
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
Subject: Re: [PATCH v2 2/2] soc: qcom: smsm: Don't log an error for hosts
 without a mailbox
To: arapaille@atlr-engineering.com, Jassi Brar <jassisinghbrar@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Luca Weiss <luca@lucaweiss.eu>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com>
 <20261203-smsm-null-mbox-v2-2-b4b6e224b127@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-smsm-null-mbox-v2-2-b4b6e224b127@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX3pM9zG8DxhZk
 1cp64AZ1dO4/EZNlgi/k9GKu9e/xQ3i/DYXYMnUqm4PSMTB6BkEsQ8TI3xqNq0+/0GXSifAHlkY
 mYv/WDiZgwrshRIQxbzJqLnrSoAeDzVVqmHacRIyBl4Rre4aCKFXUscyARu20GfiQUhkt775mZx
 JBMUXf98e7eWLMzcKoGFPsgFxxwMo0SyUcLN3nnG8Rs1XKrdiprFEDuYX88P9tqc0a6idANRyYr
 v1ezSGqQ0rjSwmcWTIyzcmuUVXCkdx7SiVg2lWHd/l6DLnL1mIjp5VWImh4R/NqyHcMVCBKJAkW
 xMtRIwvI2bQNQBvfQRZQRX4PJIT7ImIOxdp/KDKtGZrLsnMPu65FA4aT6QUkuAx2bqbwGsqp0c2
 YMZ2pYtieOJEgBTILIrVE3wCQINpQlGdW5kj2KoGnypboe9xBjlfU8zuWl7xCmOvg7PfSfPmpJY
 U2nXsAKnaegGHKSH/oQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NiBTYWx0ZWRfX9dLE/mBb59+S
 IlqghgryE3QDc791ohAOZFkyyQy/8xbgoyQacriA4iIwhZ/LEZ2M7aSus1iC+IaJFp3QFkTtwkC
 Fsw/x7tEYVL/XTPDvXd5Y7g1/jj4SP8=
X-Proofpoint-ORIG-GUID: psiHo6lcSXuAqkrHFImHRwbbU9Gip890
X-Proofpoint-GUID: psiHo6lcSXuAqkrHFImHRwbbU9Gip890
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b115648 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=4N2VlBVJ97rvGX_NC_IA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030046

On 12/3/26 11:57 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> smsm_parse_mbox() calls mbox_request_channel() for every host, so the
> mailbox core logs an error for each host that has no mailbox before smsm
> falls back to qcom,ipc. On msm8974 SMEM reports 5 hosts while mboxes has
> 4 entries, the first a null placeholder for the local host, so every
> boot prints twice:
> 
>   qcom-smsm smsm: mbox_request_channel: can't parse "mboxes" property
> 
> Use mbox_request_channel_optional() and fall back quietly when the entry
> is null or missing.
> 
> Tested on a Fairphone 2 with next-20261127: both lines are gone, hosts
> 1-3 still get their mailbox channel, and the modem comes back after
> forced restarts.
> 
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
