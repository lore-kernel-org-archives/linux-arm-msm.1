Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636668;
	b=W/iPvlZASETsHmORqcI0IKQL6WT8AI7CtmnVtEqeByjb0RK5pyA8Lqxcg+njlrDl4T2O
	 MwG76+hPSrM7mpwmX4B08V6REdvRwzk1WrEObaO4T1zvYnY/qJe6NiDP4Cx0pNRZ0fN/m
	 jyNeYJvhQBMWTipLXOTuZ7AeVpXb1h6uhY1AETYCqyQXAsokgF2ihJmHt5pSK4S9U85pr
	 M4ketKOQn08Lvny8+wd8pSKPtn0yaVYwZhuBCKIXVCAdaWy9TgtWmHs8x5X76chn4edko
	 SKm9RpjZZ6LH9Gc2wXZEHpKqJSX9rkZgI1HkTJo24TYEsUvGwXTI4fzhIelcGpJh3yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
	b=mNSqpIytmCIiky9+wnq0D/U6GShR69GHDMu74McEUg8mRrm8vgsZjJaCdlct/gOPNFML
	 rPPqO9yWJiI29eRyNPMqANWHH0zTmf5NujSrtrUybi6ojenYI2iVVz9v2k0QarRJMfUV+
	 MAJ8KSO8vayVzE+dqH6GpY1ok9E7u69gAR7xv3tRQGU+otNEyCLdhntjrGh3YF/s0WuJD
	 e1PNkLSupnOdtqiJJgL7gmq1zxLyqKfu5FNChZ7U7cBGUAQrFdpMdW6+AzRwM5OupPgaD
	 7TmAXXddmA5WpxUkCrbcC3dmL2SnvafzsMXRjMR11/GHSp0xjSwbvvt2gsN1DHtbXAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNSXjYO1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC053606A333
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:44:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC053606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jckb3NNB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MNSXjYO1
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kR38333847
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:44:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=; b=jckb3NNBldMEj7Io
	UU0xVKxjzH49Uv2xBBF0kNTumqcXKMQYWA1JTlfveuTaRRzqILdKV7qkqxyGKEH7
	MNhrHVkCS227xdJOdhH9vkQP/RkWioIw/Pfy0fGUJMGmsdniGz9uwB07+jOAB1OC
	WMB5+zcYkueqa90NFxq74/M9ay2RZe61/A7ZBpg0Z3DHBLKf0c9Ofgvlg1wdnKl1
	vM4W4e2a0b7JI5fWs6hqfkvybNXPQ/yRd96RbI21n4s5PSebvJZEZGbsC5cOJ4Du
	0D+lOsW+rlelM75NcNaD6+M8US+5kGZqi+ZOPlQi0C0sRSrFFIlHpP55vax6Qzkc
	Zq4VXw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9gv99-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:44:26 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536540909e5so5809471cf.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636664; x=1797241464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=MNSXjYO1dupIfp0/lQ69p8PJTXQc0DKkD44YSFDs6VfW7KlEriZ40hB3S6PqC6TeJ5
         TSUVB36aGJ1NX5ajlesQDB/13Fvw9jY+FwFXSv2IPpEvjH0gHmipxR5C29dLpdmTsf29
         CqF/egOvTRoMtplohFWoBf5uxZtzspMyquvF2lpyRxkAo2c+QHAWXt4g7gVKdj6QocU3
         X+/+xdNzRXKUGVvayXfK1olmxpnHUOzXYNnM9+IDfjwVJMnkBLZ+7Zg4M8oS42E4KykF
         sQ9qC3A4u6BkNwfJLAYXlI/n/xsbn2RVPtmFqAorRzRSIqPQk4Q0u0Pi9gCSJVxRQFuw
         tAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636664; x=1797241464;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8POcUgfVlejX8FeCLcGmdXV/VgrAyoah26p3jbXs6Vw=;
        b=d3PTI6mvPilDA0gcOJkna3nNly5YIY6aArd7PAjIBW7dIVKcRnVDQ46P08JVRmC8G2
         mBRb7IO3As6ZXm4Vws6XnLLfPz32euxlW12jJrZSd0oymi4lyYUv4lv7Ww8GY2wdDEjp
         ohWhRlr9ruwbb23pYYSifW5T2WO50HbHx7kj83Hkou/RBh/CmGnFi0kNQAF/xOJmuXKv
         +xI+0utVv4uSg2W/1/4tqeC3Fe6VJDg3G0wljTdpWUogYRllMVj6ymuQbXSSuMFsktXv
         0GrN/GfGw3kEmDTPze1PjV7SlQOabDHljLq129Kgx5vTJWF75HDbbQmRllivqTZCenBT
         tbyQ==
X-Forwarded-Encrypted: i=1; AL+hErHBJ/R078zZykwWva+gc4RMYFNRcW2uyoKpNjhakF0rdc68at3gJu4Fk6jDGYn9zTyTgmFHeQqbVL8BvoXC@vger.kernel.org
X-Gm-Message-State: APuU4Z/ozqozv654+0Qziwi3bN7QWkV0kY7bWPc5jwCdUm+v5UxxS2sF
	0i78qWwwncqOuKKy8b/snHRhnciE5SPL8n364h8Lw46uQz9+G/TjuG+oTB/41nEwhDJ581fDQsK
	+h9KLcZBtRSagmcebq4ij5RtkDeqEcTXwLalx2Kmtp3gR0sQhrXz+sfSuSmPEW1RyrH+h
X-Gm-Gg: AZFdTZdrwTUaNTKZZdQlwOgCo6yibeAO8xnAKxMdKUCrUietlz3+g4UnpgbdF4cgx6y
	438OTszr/j22nSjuPiQdE9bi5pcYWGMF/S2MHnlXGsP0a8Ru8CXU89F5Hh9zrjwpgwBbubNr3GE
	dq8EXhX2EUnLC0OrEIbqGIU7OZ5J91e0C6ytW7xv5EoU2jUFMjaRzFafjxKnHrWahuDsrSPY8Rv
	Gbarp0HOo+2tHFOERGVh8jubeXCc7Q01alCrc7W1wKc9gtLVeZCxwtHchUYkKDhaXMIk/jd9mEK
	v24ZAgVNvgYmgVl66V5YDp3olslkx1vvsmYNmoxEnmAWla/kvy2/11cV01UjpBCj1DqV2hfJme6
	Uk4Qenv7ijARDtypl4v1wGYFii/xJtCsxfL36mdGpjDWqD/5nSJqxJKOek183X4IWmn5gPQ==
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195526985a.0.1796636664507;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
X-Received: by 2002:a05:620a:541a:10b0:949:436e:45f1 with SMTP id af79cd13be357-94a8e14639amr1195524485a.0.1796636664050;
        Mon, 07 Dec 2026 01:44:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3821basm411451866b.30.2026.12.07.01.44.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:44:23 -0800 (PST)
Message-ID: <eda7ad25-9679-4833-aecf-af7ebb75b04a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:44:18 +0100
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
Subject: Re: [PATCH v4 2/3] remoteproc: qcom_q6v5_mss: Publish socinfo for
 Pixel modems
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Miro Mraz <mraz.miro@seznam.cz>
Cc: Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
 <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-modemsmem-v4-2-49279fa61909@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX6Pov1bIr614i
 Y+3Ffc+bxTRPOaDSomG51ZsTiQKR8YbV/E+jMcDx7BiXAtp4+WQrWEbyYlbMPxwt6NcbisONnv+
 UophdhJX9He6DROwiy1spPpIt/qU+kNsJ+QOBV34pUzhtilUIWVhp4F3GSSMSWj31jU0wjpRrzP
 3Dh3g03MyeRj5ti/apKf62zzI3PeoenrNqKJ9xgliiVwwYyr6fad9Q29gNJ6zTLYi/AR9lp82wV
 gopnjCyzvp6HTE0sKO12i9vYR1CBtXk/0ofavmJtuBViB2vtShWVLYV3PEpYR43ZmfqUyGzsTD/
 Kl3FwgdQId+EvMo2vL0T622gqZ0ohobQwNQ6365/evz1eTcl8riRj7j2N5VFkFaRwugOZ0o7kYS
 SrUwdQ5iD8C1ZUyxUZigLRKKGnl3z9/RzN8Rqe1/TOP8NevFQud39YqlCQTX4bXKmzBguavogg1
 P+P7zPdSpYy1r0WVdPw==
X-Proofpoint-ORIG-GUID: K9s5p3H8vVpaL1jTPS79C50wHLiqUZgg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXz8n0MNpfLsuW
 SAspCeDmQi6tImuXRZdbDz6B837UyduPVyCWln8xpay6cl37b39x+t6wi9DjF8hTENDnp46qnI6
 HCHGTbrpjOkCGgjCAYiu/Yop2OU0Wf0=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b167ffa cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=5DQ7ndiF4k4S2Tq0LCEA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: K9s5p3H8vVpaL1jTPS79C50wHLiqUZgg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028

On 12/3/26 8:53 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The modem firmware on Google Pixel boards (Pixel 3 through Pixel 5a)
> reads the SoC platform type, subtype and revision from the first
> vendor-reserved SMEM item (item 134) when it boots, and refuses to
> come up unless the application processor has filled it in.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
