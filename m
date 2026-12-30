Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615407;
	b=Xsq3J2nJfnGlTptwII4ylQMWeOgVCjPNahNN4fPCpeA/8OCT6ophwqKWX7Ml7L5HXKVr
	 KC8ot5Gv0ExfoYGtmmTWRDyLLR5YLBRMs7wbVjZq0/TkRSX53L5oW7iLHqEUbNAItcHLp
	 2HNe1LjzBWy1lKgV2q228Go0uLdhQw0zY5hZwSiocCRdpoqJu13lC+C2L529+jnqq6MxV
	 5t310z54vCQqH0l7LnK/UD21UEibA+F5jC2OlHMvx4iD3ZoLmHLJbNr6FZPTU0GoBF2v1
	 ueff8KqMb2saQwt0ARM5vwwx9g891emU32ZwXB7UaYeWnxJO9bNbel5pLP9mBGAQNwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615407;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
	b=iRwpashIa7+zMp1IUNXwhSFMDQdXB3kQ6kRfXq9JdrYw+2pGB4iQgcVDi0tOYD9ZDqCf
	 8J6IskibleyS1DgZo4ANTH6/V0VwT70fvqCEKHzcmcS3kz/3cO64EOyErYZu3KCK5i8w3
	 6OJpGlsDmUaPvIlqVzwUx4zAMIMolWpNQGjm6q/cyIX6eKw5pe3esTjskxECEPMi4kW9m
	 N42e4QED4mdb3bPck3Wfs4n2Bq1ETm4Ivydpww92L5sgY4kCajn6+0MuNrT0nSU+rtkA5
	 4ncebT/pO1A4jPgqSBMryKt1K0q31/tMWsUXxmMRoJbjcZj7Chrkayc+WIhD7HXphsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjCQv9ck;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW26yE73;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE82606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACE82606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjCQv9ck;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CW26yE73
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6agFo3308002
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kjsAcIPL0tVAnN2TdwV3nyRp
	tZL/gqQiK0HrBOwHqGo=; b=pjCQv9ckMaT7RpEIWHdRD4D3VoBbcATvp5/d6gq7
	xtEV3J251B3DewcUwH1mE8dxQeuFg/xibBsLnEG/qdT0jbKF96MtrNZTvN0bGAC4
	qemkx7V+ibJybohxQSmxI8e1tSgVAvPMukoH1APWoTEv71wnv+QhSUXWUbNXdSbI
	hOJ2YZS8XhVTBmpdFqB5GAMfFgWu3HhNTGwyaS8RnlRrHgxUhuxifGvqe4nN0+ap
	/DbUemyhRCyZ2X0I9hjTe3Iv0IoUU1VRW2Imb7HaZGhQLGWdINKSJ264mK3Q3cO9
	Orjwfz+0OoYvv7r4cuTyhqabh/5a0InXqBq9bFz3wNx8pQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevsv3h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 07:23:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso5520447a12.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 23:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798615399; x=1799220199; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
        b=CW26yE730xMY4zz0JCr/bZuoiy4aJGMIr0XXTA+dLpcQN6/RfK8kxTRPwCScBOKUue
         ibEIfIm2UqcCSvboN93cLGL69SvgXaaBSGajdTuLmVEQI/tNj3NBntx6zMWq1ceX7HFb
         WGdE+fbj0GhTD8xb6GoNEJs5Gho/r5NkvpQH3lg726s4xdFd4OzT4FShvvF6HcyIbfyj
         ifS0PAeh3HZtjnIeEyBXVgHgxehfS6/gmZ3JSd/MfBldNgd9dhlUIMXPr0CbY3P+qEHv
         YiAgpy6xTBW+Wl1KDOXzG2Lfudc/V+PTi5Czh7dny/o07k10+CtouoLh4KIBfVMiZ3hl
         Sc4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798615399; x=1799220199;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kjsAcIPL0tVAnN2TdwV3nyRptZL/gqQiK0HrBOwHqGo=;
        b=NmT3FTmFs/byf1cRoI+afyk9eRPXNayZ3HRrYe5g4gb3pvo3G8kxOrG7yzsliUMt7P
         7+NteXnFQ3HWMYYqGXeQiKtMYuhsIBvrNycAFuKtL0OgZ1fyfkRr+T3+T90FkaKNScZC
         KZ5xl1TryfQSV6qmTkgeDwDZL08HAZCYgl4Sp12VccObeQv0NtYBiQpyg9Fcadyy5A1Q
         KIU9JHxDhPIe3KuBqLW6D39RT3P12HdK9BzU863k/s8LkuTwt5UQsKaEEKdJflSsMtXB
         N2dKJ43jsPqIvY+C2/jzqBfCR5vMuomqJ8SwgpwceaCC6C3KLZqla2lyqov5yvh+UjqG
         Luhw==
X-Forwarded-Encrypted: i=1; AL+hErEfA3Rbbj9Xmx63bQnyGbqFXzWt4trbcZZfD+MEJkagC5u6sHinWxAqN2z2hPUwY65ccr2ZnagXtLTx268k@vger.kernel.org
X-Gm-Message-State: AB4q+uGpDXIs93OIh9OxQ7BzebDQUDfq11gQEdAmSQA1UvCMVxZm3qZ7
	X0HykihMX5aiRRoBqJJVPjF3MrXwh550LFwuI2F69Yyaa8zAvo1krW9u3aJsbsOeBETT4zaERCk
	SXSpW9GR+lLIYV+MMWsifwqFFoBUUwGdqvP0KCXIGbNzn+l38Jrx5e14VD6DzZ82LsvYw
X-Gm-Gg: AZFdTZfNQfsFQJ8RxLBdbBWL5eL03BTcclEfWaoDuZeTxQ9oq+d9Ekd12QY2UBNRIB4
	tm4j5/VDsnuOOj0iLTeuXI2JHF4cEYSLt3wmEM5cuDBd8C8YjNJPugvDvD7FgqUxYKyR1Pp636T
	dtjQtN9Hu/9UI12FZZUNnJL+siEbwCVS89ja1fTIhtaPwOSzq1ZVVJD3WSJ+76dx3icXvH5WCXW
	QPQwS4nXBoY1MikNM8SqS8GYpCvriZIc+RjJRxrIX42H4HQLx9NeB8f3cmlFjYnCxB9BIyEXc4q
	qaNSdMqz76UpBFpRMnxhr3MOCWIEIYu7E+aXvVabY/R8A63mNk0zwAQ0Dq0SSw7Ah4c+UdJ2OWq
	AlzK6T48hjvkbriQPsQ4hNZTXQBbo3rF76L5hxchYp2vv5WIy9lqDGatHeI60/sper6GS+dwZIe
	gceFbENQAJVlj48j2ODWc3Bm0=
X-Received: by 2002:a05:6a20:c902:b0:42e:1cc0:4542 with SMTP id adf61e73a8af0-430e01b4f4cmr24312739637.53.1798615399515;
        Tue, 29 Dec 2026 23:23:19 -0800 (PST)
X-Received: by 2002:a05:6a20:c902:b0:42e:1cc0:4542 with SMTP id adf61e73a8af0-430e01b4f4cmr24312710637.53.1798615399053;
        Tue, 29 Dec 2026 23:23:19 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm23119197a12.29.2026.12.29.23.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:23:18 -0800 (PST)
Date: Wed, 30 Dec 2026 15:23:12 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: kuba@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
        linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
        pabeni@redhat.com, hongmei.xu@oss.qualcomm.com, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from
 the PMA
Message-ID: <azSxYL0d0ou92jR6@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
 <179851225643.2435140.18089726308780788365@kernel.org>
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
In-Reply-To: <179851225643.2435140.18089726308780788365@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX5Y5RqitAbtJ2
 FPbu1lCox4K3Yh/Wksk4n4mVufAP7enBbB0vwwJG9DKEoFMJRwm9WUTw+tZC64zpEPFSfYqFGRu
 Vjd1DVlBl3akFT2DOLmyxVdsMYCr2XU=
X-Proofpoint-ORIG-GUID: __bH6TG_1PdoGk2wZMNjOs8CXt9pCvas
X-Proofpoint-GUID: __bH6TG_1PdoGk2wZMNjOs8CXt9pCvas
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34b168 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=nGvx34MLXVsCRFXr9EAA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX4lRkPop1aTR6
 +U2Q7uVTEGH0aOEXFiRp9tmG50G+NcnKpAnsTkI0cIi6oyqK9K18M5KWy18BunFHY1VM3+mL8ee
 TJGldzwbrLdbglTx80ioU8vr6WAlm1fa0CZVp8ZsWf7TDlwpZsb7V8HVCsehHUfHN86CBDc5wf2
 ZB08ey4FQU4JOi4kN4t20W01aBOhLbYiPdX+zBarT/T/DKsodvQVOwqQ8ygBe7LBA0U+ylWdj1Q
 anPA2ps4rc5Xg4PiG9TH+kfTYAx7EZEdSh6NwVgpltPR9LCfP9ZGRAYLbpklweC0PN/au2MfceE
 0R18HLVtA646E8t+6RcRu3YbSzI3WFuo/TmkFprrnGIGdKcgk2hcWUK+TxgDrLw6w1sa1w0SukR
 bd+OFCA/GB1dDemPTLj38xOuI64ea6oRdWGIBwjgPja5YcG9T4TX1XlAK8aHTcV3Scw5x9OS8iN
 lbjyokQrzrA84NRERbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300029

On Tue, Dec 29, 2026 at 02:44:16AM +0000, netdev-bot+sashiko@kernel.org wrote:

[...]

> Should the three backplane bits be cleared after the PMA read, or the new
> modes be described and justified in the commit message?

1.11 does also report 1000BASE-KX, 10GBASE-KX4 and 10GBASE-KR. The
driver only supports the BASE-T MDI, and aqr_config_aneg() can only
advertise BASE-T modes, so v3 will clear them after the PMA read and
say so in the commit message.

> The old list also provided ETHTOOL_LINK_MODE_MII_BIT through
> phy_gbit_features. Only TP is kept here, and the commit message doesn't
> mention MII being dropped. Is that intended?

Yes. The PHY has no MII port, and the PMA read doesn't set it, as for
the other Aquantia PHYs that use it. I'll mention it in the commit
message.

pw-bot: cr

Shawn
