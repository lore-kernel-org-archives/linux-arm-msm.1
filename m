Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658504;
	b=BniSdj2euZJXcU0p5ZiWUW3DimVimjILStpsSoBvuEpBWro79vEP9VuLFzvbqVQKikK5
	 Sv71WSKk86e8PcuMics94PvJDQI1WiiEk0fVVSf4oe3rJDmYWGf/oaLNq4sy84MF1GReh
	 1iIn4ymm+901vvw/sQYxXGCMZ/7GTUV47z7ih//4bG0jDYgnzwHIMhvgppAmaHPvu82e3
	 aRRQE1KVUDjJsUrhF3F4aNT9wkYko3Bwm0S9cbWo9+E4q0DM6OUOnocYzWpp2a/0U6u7z
	 qKm/xYY7hAGRHkA08xO7Nk+rS1FhhU2/r/KjOoVNw9y1cUQ5YsqQn4qLL2QkUzNB98w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
	b=czEk7dPo67kKTgacfKx0rRETTTsc0PUzmf3hoU2zcnNG+sDlz34iEnQr/Q9Hwl6Ec7fG
	 4nEtRE3wfbRXPUIiVtSQ455XlIKkX+gX9EOgDeYX1XN1K3ajgS8zboJQPNrW/QeMgbG0D
	 jyPGyFXd2ts8WTnkDgC7tLeCeySM++TjDqr9CzNSRBukReXLVIRPlCVvOxfraZINwAHQk
	 0vxwWK/ODCS0C1CsnM3YU+TlazgF+toDXW4bfKRIaX5LaxXE0oRinK7Z3lOsMXYtxfjM0
	 rO5ureGkETXFvSN+jTPrgEdpsPf4vKDS9TbjqRZimyjzd6HvtzqFDG9MuJUft0yserw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FZOe6/eA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0GMYthR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DDB606A32D
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 05:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZOe6/eA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0GMYthR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ2kvK5290444
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 05:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=; b=FZOe6/eAfvRRgY0/
	yaRiSIxwPQp5RXI8SSOOSxZsAV5iHGKz/1kPeKO64BTm3y/u43x29nvkYqIn1Ch/
	rhPkN9CEBfKRMdG4BAOIDXNmnGjkQkt7XpCN6cSymwpiXpexJBHgaP/06L/eK/3b
	U/YEFP6EKzRkYV/ENO14giQLmg+eIz4ca/gbnc1F7qu7woFX0hF3Ip8uNoLI8/hL
	g+K0+/gjnajbxal2oiRLUhC7j1o0cQ82Of9Ba87UnEajVsy2kvB1F+FH84lTMAad
	Z04wxkOPLtXSUNEtqsrXdcbhxKYtHbyZ8iLyn+Zc66eLJa+k6V8hBzu5soaxFZbK
	NGt5NQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gd0b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 05:35:02 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b3b7d66416so41384347b3.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 21:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797658502; x=1798263302; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=H0GMYthR/uMZJwhLnwtD/WZl1WBkpYxO9w5vdSiz+c27CV6AjpxCQ3dSALLDpTBeIV
         shKt4ZEy7Ky7Xcwvul6gXM+5oX+bFLLmPh5FfQTQrcDQv3MHf0LW4sRsaKl33zg4VSXj
         8l2Feoz4u74Ba+8B7FiIkeGm44y1qPJhhGIOp9QyQc1exdeFD6ZFOpcRJWO27/EdcYTx
         MGCGfXFEMx1rCY6YA3GvWXdlESh79h1r1nLZ+cMfTCS0/4j6d+9hHkrPpdmd4P0IIXgz
         HMGhqlkU5hGqUmn7uYFgRCybGhPvLaQvfmiYMxEuN3ec7onYguxIeAYk2j9GnlMUahyw
         OtVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658502; x=1798263302;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dc9cSDvzP6q9/lZ8AaRJ8DDmnh6RuYuRFY+bFtkyYrw=;
        b=YMfaGgZF7vH+CYcYmaeh+B3fiEm04EEr736ZtElKAeBk4gm6HmrT5zFGIn4/gbNI8n
         5JrFUWqiOEzRbVHH+yZjeiujB5ts6/NNasLgv3fkqpBpef59/NxCpWqY3ASfvAl4ATJk
         KdpR3TwOqaXOnvdzw3alpcBY9ObTTQD/0Io2fABorsydxEOR+BV3QXhY13DsOtFEr4sR
         k/BLHNh2UVMlWVa39mFMq6pieE4kaM2L4XeuS7+YY7wwUXdBrJOYDVCgknHxPj/qpE+5
         bvhOgHMBTEJgBJVQJv3NZm+ZhvmmdIhtgNIGwfb+0Sw6HNb8HKaWjoSH+w2nQMkHuV5m
         FyWA==
X-Forwarded-Encrypted: i=1; AL+hErE0smF76zwel8VDOTV8EM6ZfZnq9QIucV3dNR+TT8DKAk3zzBMqQuySbK8DnasM00lssOdlResVAAC8s2Xj@vger.kernel.org
X-Gm-Message-State: AB4q+uGNyh20o0JboE6RZLjgzrD0/QrUCYBXr87YoM+zXUDDOaINPfc8
	fiNzvxJPBbpGIlAW+5lmqShgt9FkmvWRq+5TXyv7xw3erbFQsqKn4F3XHawla5qsfLoTNziUOC5
	qegZ2WJWhEq9+l9fbzANC4c+7n0QUJzy/YLfNedvVi59mhQlOBHHa8uSYDqhrRfxvOg/+
X-Gm-Gg: AZFdTZeaTlbMZPi0JDlmC7Z5V4SupBXZIzRyTctUtWRo9cKHQqcwCebVvpOArgR0mTg
	V0XuxlmXgQPlHL4x0K48GKi3tie7FiI3wx2rxmMkHhuwKslNVMUW4j9L2R4+uTIfL0Ilm04nfpQ
	BIBXlLoe2u3G3t9rxWvWenzhO5X1/rYs6UVWvAwPL42eEE+3TYxHNx+GE70EnoRdyhmHJCY38QD
	B3XkZoSk7p3jEMNxkY3HGiQpvC0wfxZ4dvjCt/TsewwXpdEZ8+J+xJjlYwsmJz0WDKjuVZ3fk75
	LoGoIJl1l7f4+T2K2w/0JOL+sTCe5XrfIfGqoixVtSncsNdV3mwHXTEY3lsnRDRiYjhqr1mXhP5
	OFl5JifdANco8I3yE1GXfWhHsbRlXryTib28z8ONlpt0ukAVOx3uIXcvblwB6TOCJV3RWYQU8d3
	qR1w/gz8o8DVDEFDjhemRQM/4aUKeP2yhRp3OhqKGE/A3krUSLGJMoyBE=
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368847b3.18.1797658501806;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
X-Received: by 2002:a05:690c:dc1:b0:8b0:d646:95ae with SMTP id 00721157ae682-8b8e4d86135mr2368697b3.18.1797658501234;
        Fri, 18 Dec 2026 21:35:01 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm4886087b3.4.2026.12.18.21.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:35:00 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Elson Serrao <elson.serrao@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH] phy: qcom: qmp-combo: Fix AON toggle register presence check
Date: Sat, 19 Dec 2026 00:34:58 -0500
Message-ID: <179765849852.99107.5765493967594283929@oss.qualcomm.com>
In-Reply-To: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
References: <20261202044831.3528405-1-elson.serrao@oss.qualcomm.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOSBTYWx0ZWRfXz1T8iQwDQ/4E
 yisy+piBvj00oqndVTimLyXTa6lOUb1GOnETD0oORxJtrPjaBZ+k2hL6jMRTXGXsBvs9z1N75Mm
 1ImtM74Oa6wNr2b+6dEvPHClJGrU/GfKFs/p4Wf4gTzP7pQapzp+IY/Oo/4QVmr3o1nMG6Wt52q
 pKmAqcIcar+2dtcXQRgyMngQq2rWAKbuFLeLN6sSzd8AN+biIzBxKSBhG5hzb9DSJG+cU78QPHr
 ju7qBfIvXVIY95zQE3qhOZdVvODqfBj/RnGfKyTdb6/z/YNHOj1aq0y9W91n8HiS0A7JTSi1FnA
 oamui1XsVqkv9SSJS7/eDLQjXXLIt8G2Z2PUeNDDZ6Oi9n/aWmRyPzHEAQfr+VeK0EDLdRaHTPW
 BTC8PdqQKUCTRbFM2Q0wBan2bJ2dR69ztu0OUcCfWiThnoK9aaxZiKNp0ons/8X5PFDxZ2YR6/U
 uVV6B7NXGIYsUIZoqVw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b261786 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=3D7MTVxNr7XaWXFEu6YA:9 a=CjuIK1q_8ugA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: h6D6leiMYX5w1t7aNMO59dWJuF-oeSju
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOSBTYWx0ZWRfX7zzJhhty6Nh8
 CYK1Wg7vOF/v3jbNsJjwvQSOuR8vwscU2ajZ3wvuoNs9xs1iTcCtV9vxhD/vUtAM2PiGGOtjurJ
 6bQK+NRDyfOqJsgd+ohoOgfTxz59HiY=
X-Proofpoint-ORIG-GUID: h6D6leiMYX5w1t7aNMO59dWJuF-oeSju
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190019

On Tue, Dec 01, 2026 at 08:48:31PM -0800, Elson Serrao wrote:
> The driver decides whether to clear the AON toggle enable bits by using
> the USB AON toggle enable register offset as a presence indicator. On V10
> PHYs, that register resides at offset 0x00 in the COM AON register space,
> causing the check to evaluate false. As a result, the AON toggle bits are
> never cleared.

Tested in USB device mode (reverse orientation) on Hawi MTP. Without
this patch USB3 stays stuck in Rx.Detect and falls back to high-speed;
with it applied a configfs gadget enumerates at SuperSpeedPlus.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
