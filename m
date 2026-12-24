Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121064;
	b=gxnl9/e2RnsCQ47Jw6NfIxSp1IUuqkjXFYdCxWvizR/3u1jQJi7VG61ns7926xKAZp9o
	 jraqlVmE5kOrMG9W/wZZI4U5bAKr+AUe0gnSP069gu809LF7ltV5V2MujWuP/mbqGXSzp
	 cClJwv6VhimAWJOzFAmYHcX9XZK03PfVJ1Bk0IhOFjbwzLxe29QTMB/xLaIhZsINADvmH
	 uOsz2+9TWeMp5Bx64zFuOy9uDiOVuYOsOKJD3ErgmOlbBcI03HVGqL5ZWw7lo9xwsnQTD
	 dwSGHGZXo9Y0YrEXuevB4HShRt9DMRm+I2BVexCRcozmBlAoB5tUPv9zGst/qbKlgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
	b=axpeqD93rHerPeDhVDHoWaXewhfVOxqsCEn/exrffnlvf98X8cROnK9XzlQg7/tBlME+
	 2B02+MWsFT8mU5ONONxpSlGXDHdzGffLiGTujMXuumul5xwUhKhMis00dh+kX/7TsVgPY
	 Ee4vbIYZpUfNVSOAoNVp6TIcMFpWPHY129BS6gm0EJVaUoqY+2riyx619UzWJ102TLEKM
	 SWKJH47dj45DJhDnBb9L27cyU54GZhtcJy0tYhuhnyV1uRWLqawQplHvRlgcyKL0no4Vu
	 1NqHuCPbX91wJNUc9ZKQ3XtBo3wPd3PG4Lg9xAyMmgTxf8pZFdv5kAmEqdLoufbbVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+uzo4v6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcUMRUp0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13392606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13392606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f+uzo4v6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hcUMRUp0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3rU73776925
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=meCVLg4idNIIrhfF7VJ2zwuF
	wsDILSHgXnrHuNLW2X8=; b=f+uzo4v6+l1yy0NwIjv+OA/6iCvn4H7R87/F43EF
	nntw9ebUgcZY2JFaY+dAhMv8J0P7cEQHyK9YtTepNLlE5MGZCX1XjtHmXVycShal
	PnvYPUaH+h1IkkhbR48OhxSCVMHwzIxMv8+sAs+rNJ7v4Y81+lFrRCpoosgM+EL6
	yHHlsRqI0+tOUFuCapYZffZThBSEVigegOIaHvaBiPHjsHy+X2a0Di2dWIt7WVfI
	9Hy5jE3w843S/BMs9/sCG6JixoqPPdUr8bFCJ61O9QmzfesajUOMNmWZdy2iZnSD
	pZJYr3AlY6/IzAEgVSUyhWFsIwL4b7CHkO2Cye6Z/LyeiA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bvft0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:04:23 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7dd75efcf09so414760137.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 06:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121062; x=1798725862; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
        b=hcUMRUp0domYF8bpx2E4EWLf14ZHKPFWI+LCbXyiqbpBDtQuOKtlGE56fM2SnT1p7V
         hGrDlFU8HSVcWmwPTb+TIO49UDZpufMeFV4AdvRZ/kSt93Ra+osL2IA7f3PSVkrO4J1H
         BtKe2XdQfU1O7rDwW+SJ+K6/U/6yyMws81HXsIhVm2C8IMLZ7dpQDdqsJ7i4T2IprD3Q
         9wkbUyll4ooqVCzOvC2FrkZuoxrLLYbUHwruDYeMyJUF6ZQCtBfLLMICCaWojo4XUPFF
         tjK6n4TVKyOiHX1kHeTyToX6dhdgWQnKfC/CCnkIlbDc0k25e4nSHp8AuWqMrGL+Hx+A
         /VoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121062; x=1798725862;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meCVLg4idNIIrhfF7VJ2zwuFwsDILSHgXnrHuNLW2X8=;
        b=o8a0vSWxZeeFmDALMV9xJjKE9slLEktVGg6Okqs6vEZMjShb8rBKXGpSXeFzpXDBPL
         zVElN+ffymrwQbJ6zDpHYunVRMUIThWo+21gXBtrWpZLMbLPCkM1SJAxLl3MURFUgOGd
         HHsr9Q0fcAmBtniazPZpace339SZsC3SC9xX1XD3Mjtwdg+x9tBDCAqI9jGMSl7KefLn
         XcJGZAzz7UOagq98pR0lq62ODvUdVlUnqhFWwV64NgVAIe8//xtY5YpuxL8cEOKVOToO
         25vQRqClad4d+0DCqfS57WL/+zIMFhZh4vymrMnFP5EWbqwlWT+rnQztnh8tj4Yca9Zq
         vjEg==
X-Forwarded-Encrypted: i=1; AL+hErGUHDKDo1c5lGNYaomcuvSORIu1ZzeZgpdBbFLwFvWdDTKdfy/YYqags/1eGuMnTUFXKTSGwNCrNG9CkWMb@vger.kernel.org
X-Gm-Message-State: AB4q+uE3/qCpR+ow92a2Or3v4Vpmo5KMwnekXPqs4buRQlHmOJExOUu/
	dAiM7GHK45mzheQ7dsNbxkGYafXLXMFdp77AprHjcETtgi1c1Lt/WP2hINbi4qr7LtTSwvvoJe8
	0NcANx/XRoqKSCaBUOW3S3FK7mT6uG8bFRsg6wg3t1Z5Yiqu4cI+Ecq78zeOKhzTwQq4l
X-Gm-Gg: AZFdTZfY25JeMz84k4O/8asdrIb2ybmeVpr2/J50qJiTAxINWS+kcAOlINc4I0o2BAe
	s6HT5oi/L0B0yXCJm7ChmKqwNAxV5uKWKNBih4yl44XLF2FHCTcrhGsYCdLNdNbch5/RuLVOB29
	uNZuHWfLHNCyJMdVrNa9jkeZSzkQAu4TdOoFVgD+lpRqac36DEyvhDS2DwZkch1fZ0i7Gv8oK8s
	7trRIQr2O8fA4qb5A+A9TJ53ex7kMLpYixY5LQa+geZlGzm/J7aUrCyGeVwlZV2EerDILxV2Xdy
	DWM+0nfP5d0vOjB6jysMlyKRb1nIrpGRa+H7D61+ACt0ZDFSZJ4MNOAJ1fM53XyRf/eK0OsVGW4
	BgJxtyJ5H4mnDt8lsA/MCRyzaLkEsFf/+7ralPy6X/0nCJRHcoZLGE/cgK30x69cnNEd+js/n+F
	7G
X-Received: by 2002:a05:6102:5091:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7ddbffe76camr2579445137.25.1798121061986;
        Thu, 24 Dec 2026 06:04:21 -0800 (PST)
X-Received: by 2002:a05:6102:5091:b0:7d8:f6f7:2052 with SMTP id ada2fe7eead31-7ddbffe76camr2579371137.25.1798121061308;
        Thu, 24 Dec 2026 06:04:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm616855e9.9.2026.12.24.06.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:04:20 -0800 (PST)
Date: Thu, 24 Dec 2026 16:04:18 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: eliza: fix apps SMMU interrupts
Message-ID: <g7fczjfv4leii2hgjxowzcwomq7mr36r66wsu2xdcqhrz5xsr2@tsm6hnloh6sc>
References: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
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
In-Reply-To: <20261222-eliza-smmu-irq-v1-1-6c1617480de7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: AeJGMoM_yJXrWx2ez93pjvgNpai5YLxy
X-Proofpoint-GUID: AeJGMoM_yJXrWx2ez93pjvgNpai5YLxy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NSBTYWx0ZWRfX3fdZe3k8cTaX
 Dcsd9xVV3wfj3PuiwVuE9fU40YRXC77E1A/oWIur39B81uk4ayTvAjvhpdwMum3dbXkVf9KxeJi
 Otw0qJYMGJU4vy130x0zBoT3Llyg46I=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2d2667 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=G-l6lAKQWVnVqYAMZEUA:9 a=CjuIK1q_8ugA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NSBTYWx0ZWRfX8+FqelgR5gJU
 RI8iavekGnJekQC+s58stNkKuduf5+yy3u4E0MlZUawhVx09aWlz/HkhSTaJs0rIKihvCSSnAMd
 TZ+2kreml/PmH1s21yMw//yWT/9F6y6+PjKvA1hUn8TMgO4h/687WjfJbhuPdaUyd3vv+JjFG46
 85ytlIXjkYPiCrXEGJfaoE0qnftpCsqe6UNaA3epgs1i0U+Z5IoeW0CHFBj1MX0lkzgAncWS36b
 pa9vEJOf6pfdpZJddklUEG+GderjWy6SHgyY3Ws4PyuuMQabgFBoQUTcgsHlxE4PtKPR2bW+rqj
 2dUXRROQBAtdQvyLfknWzGVmwlTk6AWYIDC0S8HcyE/d7D1CO1r851Rl7Mc5Wec1Y5VbscGYx3m
 n9DdtiFw9fz4KJYTAB9P4hIfJb5FbetdkZblS5HfXNACVW1o7rC17xPMg85zktvFTTICZxpZW9C
 sE3nFbhdMA2Nv06I8FQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240055

On 26-12-22 13:02:33, Tyler Baker wrote:
> Context banks 84 and 88 to 95 list the interrupt one above the one they
> raise, so a fault in any of them is never reported. Linux hands out the
> banks from the bottom and rarely gets that far, which hid it.
> 
> Use the right ones, the same as on SM8550 and SM8650.
> 
> Fixes: af20af39fc09 ("arm64: dts: qcom: Introduce Eliza Soc base dtsi")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Thanks for fixing this.

LGTM, so:

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
