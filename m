Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008872;
	b=UvZ7r2P1FqW5rzUipOaYxhxLs1jKNOnHkNtrBKgYzr2oR/iyIr7Yg3U/u9zxHb4pj3NC
	 eAHxBcHpUs06ZOMRxD8vUeGEJK0QJgoZ1Ppuu79j0eOGW3aGUzo770Qj0ZZ4pF0vLgwR5
	 W0jqSpvoqAb8a0/tJ8MIL9dEz5T3W9PUczzJpRilhiwrJyyotr/YkzyiT5fLAkeVRdh2S
	 nLDq87JkPH5AqyMPgO0p8s2lH2q/UHNPdyEVfNVNdjCTQcYo8rf7QiOTbCARW+Z3OcDaQ
	 Fxmolpfpri4CjYVp0Q+MLk47ia/Igfep1Ucq1Ou57D0l/vDBnBdqQuZuTTTs+TEL2xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008872;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/rNIr/4rKZoGqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=;
	b=mM106QYH0xRXpLSUwcWVXWVwNxG89wHHeCptt3JSbWvsh2RHn9oAXB1MZL5/8HS1dhti
	 tEodrWOOhUvywmkQaKaktRixh03Ve0l8aOrZ3H8GhA0TwjWJLQv44vMBIoo8U97AF3pmA
	 vnQJlfaobAbFI/5Dw41UYGIJryzzzUd9nVDUI9att2ixrnIFvEFu5coXVQ5qj1eBaDxyt
	 oX48BeobqKt3ugLzNvNoOvjNXV4IAyUdKPAB0p/LfeHYql/V9O0YyBew+0D9pa9Q0QjbQ
	 62KX68CblvVBcD+vMxot04Dz4x9VFpSSwSYgEPqRMSkWOWRMKuvftfkdpzyYeiBh2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Y/FV4oG2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzDISlRV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AB6606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y/FV4oG2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IzDISlRV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGucXP1173500
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:07:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/rNIr/4rKZo
	GqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=; b=Y/FV4oG2tSQb16AgyYgCanSYm/a
	p+kbKH0bweBARvlAAhUuGRJ1Wnma4+ppgaIJKqeFrkmnk/ZSSCCh2IV3rh/Ej21Q
	iIUv5lML87Q7B4y2gl0EiG5YlqhftI5pEhA9xss1/yoF3Wg8T84CCYfTxtVqdMxj
	XiZJZUTvyzERMVdMcJEvARtZJ+ITRymcDRASLP8miCVXEz7Nb0xYP5E3exAoYtbW
	V5XTw9NX1UZ/T2j8OKFoFjba3s7IJQ5pw7Tu801NAQtBPTruNgd6AOk63q0G2PLc
	HrlBmt6Y3QYF1Dy5f4BU124Fk/hJAF6UAOMPBT2pBKL9HlwKE6qPErV+mOg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92e54-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:07:51 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso1108601a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008870; x=1797613670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/rNIr/4rKZoGqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=;
        b=IzDISlRVhizf99Vf7NbTa7VeCE8s9lZR/k0iVLdVUhiksQ5KwdObcqwOkpcV1anpWR
         mxNH2a6okAFY/Exxlcy/oQfUlf3ZwyOyJReJXhdXbsWJwIzr0LZTQRKDQ/NEQtnjt0AX
         P7lIZi+WAm/tCjlxOeiSFnL1CXKT/VWLwTlQ4QYI+f9nwIZxr8AQrvXwqntbs/gaY3oo
         3sO1tFzWnl/hg9m3LyFXAvZ+CBECQpuR29pZqZ2pU4yaFgSMwZxYnQIdqhWY7cM97bsD
         31Hgf8aS9OgZ2zoHdnrWEqyzKwJD3TbibxCpoHBl/24DGa7dyRyKwXYZodj4KzQOc8eZ
         gyzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008870; x=1797613670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/rNIr/4rKZoGqgRd9mVcQe4gqXYZnzvRF3h+FR3Maq4=;
        b=fx9QpIEAjIjcmEcTdxEGDjA/7PhjiMabOAMsJANcBlf1cx3qPAMyHie98OlaUk2Mkq
         H7PsDgKfkEcC0Z9T2IG7146VqWuD7zp17/ajTKA0qImodUGHCago3M7i5iXaJIPE4ufD
         o1ZjA+Tdf5QCDN8zhZZFpx4Y7U9VeVz7ska11TWgYS8WCSVGqsLPu5ZxdGQEr6i8zWP2
         56DGw0nErbQN5/hYvCuNZeTD4ddx2EEDadPyccSdvNV6xInlZ6ydFk4isUAwgbRGeNa8
         +dcvqHmYlCsa+ydoDvIMWxWO+J0bfxGg2PVOyaUU18YQPdnYQI6GjWl7N/9PeGA42KSo
         Oh9Q==
X-Forwarded-Encrypted: i=1; AL+hErGsh1HCXepYH87x3p1N/zfJSl+vpGbqN7fc4qDiBqbPI5Ip2MXmDlsZmYKbE8d23mri+MWmNyhJdGfT9Aho@vger.kernel.org
X-Gm-Message-State: AB4q+uHvBTXgk20GbdiNs1us80OPtbo1m9GIK+W6/zIpFBrurawGzw3P
	Atxag3B9nbdsr7xQRw5yY3W+P7eSyK2oRiSlZcWHjR3AodkLcRbkgKXmD3nJQsFd3XrShw7gOND
	qOruZa6W87vg9mo0ssXxQ9kyhZkiSJ5Urw2mWuKIIvNpvppD8VycZAacHAgDvTV4y3JQN
X-Gm-Gg: AZFdTZeWPqY0nVAgXy47spK8Ky5bwdeqYo9lye27z1D3lDqmPJSbj85vrAPOIRfgz96
	OrNqOCTO8vI8bL31m1vEP0vm48Bf3WtkOz33Cr/1O7W6KCmaCldYpz0GwG5+I1YmP71PQIBdMtk
	ZsCDb3DGkjHhheyXlCqEoMWDPf3CQ1tODV9jb1Gp+vOiIiCdshKDD6ZWvRIvbaYWAEKEo4SD0Rw
	sfGIWV7iVyAlzXnLpWNF5tomyqVXBD9yEfZiPODT8ziQyGb5HdrvKBrUrPPcIfbLl1MaaEK0Vpv
	dzhJiziNlveUCW6SRdWBjm/W/VsPDCnltFEtczXU2ewWDuECZZssyvVLVVnEba2cJ7PTVWA3Ut+
	8BT4VN31F4ld7pnEt7U5WWCIfSCPiJLKXJS76MAdPimBYlI/SYI4dwVsUPmjZ1rMh1RFCszrV
X-Received: by 2002:a17:90b:4c0e:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b8ba877f84mr2954369a91.54.1797008870266;
        Fri, 11 Dec 2026 09:07:50 -0800 (PST)
X-Received: by 2002:a17:90b:4c0e:b0:3b5:aa21:c5d2 with SMTP id 98e67ed59e1d1-3b8ba877f84mr2954328a91.54.1797008869648;
        Fri, 11 Dec 2026 09:07:49 -0800 (PST)
Received: from hu-anane-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm4577453a91.14.2026.12.11.09.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:07:49 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_bkumar@quicinc.com, quic_chennak@quicinc.com,
        dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH 2/2] misc: fastrpc: expose unsigned PD node for compute-capable ADSP
Date: Fri, 11 Dec 2026 22:37:44 +0530
Message-Id: <20261211170744.3263129-1-anandu.e@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cb4d9a71-ac2a-4b36-8a73-eb7dc500796a@oss.qualcomm.com>
References: <cb4d9a71-ac2a-4b36-8a73-eb7dc500796a@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX6GGTVGEiP9uN
 WIYLhM6S14HvoFi04oVz4b7HMCwXxe+KinDEVHCVE6egEMV3SxGmA10CSdToOQ/jyq1V+PlOLNj
 O24SKWC3ih75D6TY40CvUyRAZ4814sY=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c2de7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=Yy5O9RkrHAmZlcD1VIMA:9
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 4hkdBw6J5f-DRQyvo2NPm6dVca5KcXab
X-Proofpoint-ORIG-GUID: 4hkdBw6J5f-DRQyvo2NPm6dVca5KcXab
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfXwAWgGvfb6ZQQ
 PA/gCa1jUkuHWsUxWz8tM51qjaY/2vO94biK3ZnJECQVNFTGzt0rA8ZH7oN+leM2WFqFs0bPFnx
 16ZhJQNn6knvWb1RIf7uR6BPFwumVtCOeUH0Gy7X75uCg5+I809//2+jne/qj1KaYXFZuOu2Av2
 jFVciND4rB6eRV1n6hbGR8MvQNzIi3d4tsxeI01MUyzWUHIuyPcGixMlQVO8kPy4fAodO6pMvEp
 qwFByJwdfQ16sVVLH2nC3ct6JkSHedZ4/AvjEf+Nv0cP4z2yYteoI5skJ4sFtMjO3bgcJ0tCNLz
 LennCAUSjetsPYdAAPqpxHG6EX9ItwzxZVQ1NtELJUiQrKjIvNEGuAwV2GsERdxZlrs10cC08Wr
 FheQS/6c7w4j+DAWYv8YOBgbGNU6qA931xDWfNkp03NLVymXnX82MHYa+MQ++GIa0DHztn+ZrkN
 +9JZdDUcQdeM+FFHOeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110068

Hi Konrad,

On 11/27/26 11:06 AM, Konrad Dybcio wrote:
> With capability discovery in place, can we drop the domain_id
> handling from the driver altogether?

Good question. I'd rather not fold that into this series -- I'll look
into it separately and send it as its own follow-up if it turns out
to be feasible, instead of mixing a domain_id rework into the
capability-query/unsigned-node change here.

Anandu
