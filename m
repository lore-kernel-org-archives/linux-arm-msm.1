Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845315;
	b=vv0h9ipHGXbbXjejJrUMwDDWzeXdsM4BTT1YVL9ktzDHi0NmrNeR1wn5E8APOZvXcR+b
	 nPBpKruee2tq6pwcOaaFJqGT5V5EbGWTBJx+8006zwnvd5a3F43IfnG2DnYrrwi4QrSM7
	 uB7aqKkKY6BAnSRd2lo0OSoRX3KewBCxNbzvw6D4xONv+0lRXPGeGt3nAGAibShv6A6zZ
	 tyJeyf4Bemmea2eA/tpRvD3ar7aaSPzHmqpUOKTI6CH9A5vzEOsvlJamwLKtGX4e2CVQP
	 dZM4vO8OPXl1QKipXj4kB4foKTDqczmkmJ6imQJJr70VqZH4/U0pBR6urtZ4Hpm02wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
	b=cTDb+XHvSewlI5GyE9/8pgh6mi1P6l5nuSDxC7R/bAmQccdha1g5bvllOGizV8csEV/8
	 dBnCFD7TdpvHM3AxM9wx/xd/mN/hKZTDLChQ3LoLDO1VMFlja/1TXgzphtnPSD4GDLOU9
	 NGgxxLnWchjbhBbwXb/if0EObqzuZTbLxdZdQVzlA5jH5QTiValX72IcOsq7AdoPz5PSG
	 zY3ZPa23eHPaFS/oSmqX4Ru3slWb77bw0EPibGXFO5wzfwO5vCcB9DKm/fm5sZt5W/45y
	 6oIS4HAxGYhxMSkWAuue59WhCJI0U15yHcBd1MFsJYmzqngjbVn26jRJuELOv+dT1GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUswJrY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ep7vqD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7FE606A33D
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7FE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iUswJrY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ep7vqD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pFhk3784891
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:28:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=2hG/0pvEg5TXzAZ0ilOlLRh/
	muHL2XwD4uWLE/5ZGcc=; b=iUswJrY8xhGLSlHDgTTWGXExd1p7i3NSNUC7an6n
	/YNr+y9D7rVBwgICX4UUi8joPa7OoGBa0X6k8aUBWeHzMnP36qvY+NOWDQTJHsLM
	qU7/2Km8t8/xceSvOr50e7dN67Mz+qwqNHOUK1hf5auUWrb+IVE3keWQ+7PlK/lN
	mgjgGY8TZ48wBmIgDRXgFIDmdU5lRfhY0q8Df7Vde4J7+zuHpnd5bQZIJ63RXSfc
	TFNG1H5Bl18VLvtaIDMn8xClQjrpVW83NbqBvQKQcPRfW63aPvyMJUAufsakl26l
	VSzUELS9gD2j1ZERdqoUz0gjuqTLEKjvSrTgbJScFRUXzg==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2agkkv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:28:33 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b620482f57so3119161c88.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845313; x=1798450113; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
        b=P9ep7vqDdG06ucO3TKbf9ISNHew8gYJf+o+iudZIWgQMWn2RLNsdXNoKrVbO4uWh+U
         UXBpW/7uK+I+6Qgw6wqSQeMjNVrmB0TmjayR45i6H8Q1iEPXyOwZ2d/4aTHc7s7dfDeB
         9J9rzakHlPzkeXx8P06mcqr/CZNs+PdDOe7hwHFnipsZBRxbxL5/jI6hCLcSWa8DwPaU
         YvGLTJWzJvMmJ0SZ1YGvszGkFKRg1egiE6fjhDTI+WHWLrqJWRMi1LsOBCneR+LRgSSP
         UP5IpJDJmclQvXQHQ00u2cp+keCY83zCuMwAib03WgFsduG81S99LwWhoFvlhgZx9Qcx
         xn7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845313; x=1798450113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2hG/0pvEg5TXzAZ0ilOlLRh/muHL2XwD4uWLE/5ZGcc=;
        b=ngMu7w2AmQWrhEkvXci9yLojyDzsFUxhdpEI34V/YV1n0/fjt8pYdcEhzP2KoOXyiD
         8AQ3RjrcIofO7yHFBEcAiZVLlUeIXSG/yVE0YqR/dSXMyk6LC5wfsdrkw3bjCShNF/lX
         YDYYAvYUENw7Lk7f1ddAquuekj5GiXI3ELYpBPEiIEjjr4hE9fnx1SVvaQ4z6Da219lG
         U3lLR4s0h6xM0YT94LI3QC2bqqmg/XoyEv3WjAgh/4QwaLWBF7/HbqBJbWl9lr6I/lL3
         X3b3DB7gHet9qxRU1eLsBtCbV3+2tkjYsevdnlBa39+DnLMbiyPbyXjmyHm7n/ZjdITM
         iGGQ==
X-Forwarded-Encrypted: i=1; AL+hErHCHgC/RtU6McbGxxT0ntD2yPt5PVfpy707fWQZcXGXn4LIgFPuvrQa5r1iFWyxKXfCps7uBB2mCMjsixq8@vger.kernel.org
X-Gm-Message-State: AB4q+uHwBxd+z4GInsqNf2Ekfus/fIMLLj0EbVE78/1w5Y8iunpkNSxw
	NWBm5h7C2+j7LeMyyLY8HtN3Bg9kf4j6UdRAxspoMpFZoBwH//evqxHbzgOlhfjBlnmJizceSNz
	7Wb+6aynZqjwehVvfX/Rw+TDKQOMgzt9C126A7cCra+Sr8HdFExSwnoGRkxxOo155mQ+S
X-Gm-Gg: AZFdTZemD6h099jJ6kVcViPa6uR8DkS/DESwXLM8EnrzZln1NV663bmtvdOCwmazZ3s
	RWn1BI273YAqp0BgfnmaTJ9C3pJyYU9Fh+5jcmA4OjcwSYKWyeFHNLKzHBAR1U2j+290JwXW6Zz
	YitnxOvXN+zZvsE1lG1Q4dTaZJR1sMWUGu81b7R2t/qEmQvTXdfXOA52nzhKfNGS5LXGHPvmx3I
	3mEOkcQJ5ggNkRwwG1cYCz+PCrXWTY1+QFwAHTzaH1+DJgMDGU5i6O7xAScKuo5MPK5QGKhC1j/
	zVBTxNjgnxNLu1R0vNT7Vneq7FARbD8HSNyOW53Tw/Qkw57xifnI0WBMXaAtBU11OEcc8XTJPnf
	lUAZXzLvGOs0CPSs7JBeiUZlvNjFzCUjWK043ASlaPz7Q/u2NalGmBqmNu0pBy0SG4kha0fr3Kh
	BhwCERoYq6NJt6bYeGZHRmAKtK0Q==
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c15152aa5emr9427751c88.32.1797845312564;
        Mon, 21 Dec 2026 01:28:32 -0800 (PST)
X-Received: by 2002:a05:7022:41:b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1c15152aa5emr9427729c88.32.1797845311937;
        Mon, 21 Dec 2026 01:28:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm22081517c88.12.2026.12.21.01.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:28:31 -0800 (PST)
Date: Mon, 21 Dec 2026 17:28:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC v2 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Message-ID: <ayjxOVxyeoL_RlCB@QCOM-aGQu4IUr3Y>
References: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261221042122.589741-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX8RRHZQQSk7M/
 JiNB1EH2DKhW73eh5qElZ9EjLk0VYqzg/ipjwf/c1vILJ5jXEz48yUX6fQywCt/TZnMYrUzpKI5
 eyqK0pqumsBJMbNNasppyofDxMTpGd4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfXzrkiMGPuPl/Z
 5ozCjcE0PrdDPqWnfm5qo5LpyLGTUwkn05p2XvAUqZZlYIhe+HswT80TAgZEnMP/2cedZesIotx
 hIvwy3PGZ223QRRXD5jIhfWcy0DrcWvMFiNJJL3Gh7J2kuSUQ93ObAtzT1o49x3+M8a5/BG+hmi
 IW/Ds4gbObI2Kr4ZLW+u+8IdGLCzEBF2JfyDWuP/wann4PALimsR+uiZ1c4GTlalr47HwQgpADu
 V+PGWGJHbi/L9TZR4HjNu79MWKlSiDIRjHTOYDesPWdfmwRfaPqU/Dd6Qg+oAi0VrdOLAM4knNr
 Tjk2UF6hTwy67qZnKKHy1k2+ggl8yhjbyKl0z8bPFXwE8vqBB2RiaK1itEm0byBDMDWZwO/RPNI
 T9gEMzGos2FtKIcPyl6I70qRqYvNio0B26rsHiGESVaCE6xT9djZ3PaKZaPSB3ull4RUqPnF9tO
 /hEzCMC2jSFaj1iUvdg==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28f141 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h0-5A9aEHOBIcx5HuEAA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: Uxq6o5Q6WNFSvli14o4iHgY_A-0ltHWZ
X-Proofpoint-ORIG-GUID: Uxq6o5Q6WNFSvli14o4iHgY_A-0ltHWZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On Mon, Dec 21, 2026 at 12:21:19PM +0800, Shawn Guo wrote:
> Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
> enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
> resources owned by ADSP0, which the remoteproc driver handles from the
> per-instance compatibles, so no extra DT property is needed.
> 
> Dependencies:
> - [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
>   https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
> - [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
>   https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
> - [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
>   https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/
> 
> Changes in v2:
> - Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
> - Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
>   ADSP2 is not available on "AD" SKUs
> - Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Disregard it. Sorry for the noise!

Shawn
